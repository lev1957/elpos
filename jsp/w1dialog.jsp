
  body { font-family: Arial, sans-serif; margin: 20px; }
  button { margin-right: 6px; padding: 2px 8px; font-size: 14px; }

  textarea { font-family: monospace; }

  #dialog {
    display: none;
    position: fixed;
    top: 40%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: #fff;
    border: 2px solid #888;
    border-radius: 8px;
    padding: 15px;
    box-shadow: 0 0 10px rgba(0,0,0,0.3);
    text-align: center;
    width: 300px;
  }

  #overlay {
    display: none;
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.3);
  }

  #dialog button {
    margin: 6px;
    padding: 6px 10px;
  }
