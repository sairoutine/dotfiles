// Shift+Enter で LF ("\n" = Ctrl+J) を送る。Claude Code では chat:newline（改行）になる。
exports.decorateTerm = (Term, { React }) =>
  class extends React.Component {
    constructor(props) {
      super(props);
      this._onDecorated = this._onDecorated.bind(this);
      this._onKeyDown = this._onKeyDown.bind(this);
    }
    _onKeyDown(e) {
      if (e.key === 'Enter' && e.shiftKey && !e.metaKey && !e.ctrlKey && !e.altKey) {
        e.preventDefault();
        e.stopPropagation();
        window.rpc.emit('data', { uid: this.props.uid, data: '\n', escaped: false });
      }
    }
    _onDecorated(term) {
      if (this.props.onDecorated) this.props.onDecorated(term);
      if (term && term.termRef && !this._attached) {
        term.termRef.addEventListener('keydown', this._onKeyDown, true);
        this._attached = true;
      }
    }
    render() {
      return React.createElement(Term, Object.assign({}, this.props, { onDecorated: this._onDecorated }));
    }
  };
