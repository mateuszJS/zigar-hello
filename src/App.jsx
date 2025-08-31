import { hello } from '../zig/hello.zig';

function App() {
  return (
    <div className="App">
      <button onClick={() => hello({
          linear: {
            stops: [
              0,
              1,
            ],
          }
      })}>
        Say hello
      </button>
    </div>
  );
}

export default App