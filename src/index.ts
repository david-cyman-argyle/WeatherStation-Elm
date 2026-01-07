import './styles.css';
// @ts-ignore
import {Elm} from "./Main.elm";

let socket: WebSocket | null = null;

const app = Elm.Main.init({
        node: document.getElementById('elm'),
        flags: {
            count: fetchCount(),
            apiUrl: "http://api.argyleweather.com"
        }
    }
);

// ---- fetch ----
function fetchCount(): number | null {
    const raw = localStorage.getItem("count");
    if (raw === null) {
        return null;
    }

    const value = Number(raw);
    // @ts-ignore
    if (!Number.isInteger(value)) {
        return null;
    }

    return value;
}

app.ports.saveCount.subscribe((count: number) => {
    // @ts-ignore
    if (!Number.isInteger(count)) return;
    localStorage.setItem("count", String(count));
});

app.ports.connectWebSocket.subscribe(() => {
    if (socket !== null) {
        socket.close();
    }

    console.log("Connecting to WebSocket server...");
    socket = new WebSocket("ws://api.argyleweather.com/latest");
    socket.addEventListener('open', function (event) {
        console.log("WebSocket connection established.");
    });

    socket.addEventListener('message', function (event) {
        try {
            console.debug("Received message", event.data);
            if (typeof event.data !== "string") {
                console.warn("Ignoring non-string WebSocket message");
                return;
            }
            app.ports.onWebSocketText.send(event.data);
        } catch (e) {
            console.error("Error parsing WebSocket message:", e);
        }
    });

    socket.addEventListener('close', function (event) {
        console.log("WebSocket connection closed.");
    });

    socket.addEventListener('error', function (event) {
        console.error("WebSocket error observed:", event);
    });
});