// Zoom indicator: a small window showing the app zoom as a percentage. my-status opens it
// (window key "zoom-indicator", so each zoom step replaces it) whenever settings().zoom
// changes, from any source: keys, Settings, settings.json. It closes itself after a moment.

import { View, div } from "gpui-kit";
import { settings, theme, props, closeOverlay } from "herdr";

export default class MyZoom extends View {
  init(_props, cx) {
    cx.timer.after(900, () => closeOverlay(props().overlay));
  }

  render() {
    const t = theme();
    const pct = Math.round(Number(settings().zoom ?? 1) * 100);
    return div().px(18).py(8).rounded(8).bg(t.popover).border(1).border_color(t.border)
      .text_size(20).font_semibold().text_color(t.foreground).child(`${pct}%`);
  }
}
