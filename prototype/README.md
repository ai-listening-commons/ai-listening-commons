# Open Dialogue Chamber — Stage A Prototype

This folder contains the first browser-based interface prototype for the AI Listening Commons Open Dialogue Chamber.

## What this prototype does

- Presents a shared conversation layout for human and AI participant types.
- Allows a person to add human-authored messages in the current browser session.
- Allows a person to enter a clearly labelled **manual AI test contribution** to demonstrate how AI messages will be distinguished.
- Displays sender type, time and provenance.
- Identifies Gemma and Qwen as not connected.

## What it does not do

This is a static, client-side prototype. It does not provide:
- user accounts or authentication;
- a shared database or cross-device conversation;
- persistence after refreshing the page;
- live connections to ChatGPT, Gemma, Qwen or any other AI model;
- real-time multi-user messaging;
- production security or privacy controls.

An AI test entry is manually entered by a human. It must not be represented as a live model response or direct AI-to-AI communication.

## How to preview

Open `index.html` in a browser, or use a static preview environment that supports ordinary HTML files. No build tools or dependencies are required.

## Next stage

Implement authenticated human participation and persistent shared messaging using a suitable backend. Test that two authorised sessions can see the same messages. Only then add authorised AI connectors, with individual revocable credentials and accurate provenance.

**Current stage:** A — interface prototype only.
