import type { Register, ThemeSetArgs } from 'claude-code'
const colors: any = {"v":1,"id":"mod-theme","label":"Granate y naranja","inputs":{"dark":{"gray-0":"#ffffff","gray-10":"#fffbfc","gray-20":"#fdf8f9","gray-30":"#faf5f6","gray-40":"#f7f2f3",
"gray-50":"#f4eeef","gray-60":"#f1ebec","gray-70":"#eee8e9","gray-80":"#ece5e6","gray-90":"#e9e1e3","gray-100":"#e6dee0","gray-150":"#d9cfd1","gray-200":"#cbbfc2",
"gray-250":"#c1b5b8","gray-300":"#b7aaae","gray-350":"#ada0a4","gray-400":"#a3969a","gray-450":"#908588","gray-500":"#7e7376","gray-550":"#6c6365","gray-600":"#5b5355",
"gray-650":"#4a4345","gray-700":"#3a3435","gray-750":"#2a2527","gray-800":"#1b1718","gray-810":"#191516","gray-820":"#161314","gray-830":"#141112","gray-840":"#110e0f",
"gray-850":"#0c0a0b","gray-860":"#060506","gray-870":"#030202","gray-880":"#010101","gray-890":"#000000","gray-900":"#000000","role-accent-50":"#feece8",
"role-accent-100":"#ffd6c8","role-accent-250":"#f39b7c","role-accent-300":"#f08561","role-accent-400":"#e55605","role-accent-450":"#cf4f00","role-accent-600":"#933b00",
"role-accent-700":"#6a2900","role-accent-800":"#421500","role-accent-850":"#2f0b00","role-accent-fill":"#cf4f00","role-accent-fill-hover":"#ba4900","role-accent-on":"#000000",
"role-danger-100":"#f9d5d5","role-danger-250":"#ef9393","role-danger-300":"#ec7b7d","role-danger-400":"#e64f4f","role-danger-450":"#d64545","role-danger-600":"#9f2d2e",
"role-danger-700":"#731f20","role-danger-800":"#451213","role-danger-fill":"#d64545","role-danger-fill-hover":"#c34040","role-danger-on":"#000000","role-success-100":"#cee9d6",
"role-success-250":"#81c99a","role-success-400":"#3ea56a","role-success-450":"#3b9b63","role-success-600":"#236740","role-success-700":"#1b4a2e","role-success-800":"#17281d",
"role-success-fill":"#3b9b63","role-success-fill-hover":"#2e8454","role-success-on":"#000000","role-warning-100":"#f4dea7","role-warning-200":"#f2b82b",
"role-warning-250":"#e9ab1e","role-warning-300":"#dca11e","role-warning-600":"#744f09","role-warning-700":"#533504","role-warning-800":"#311e01","role-warning-fill":"#f2b82b",
"role-warning-fill-hover":"#dca11e","role-warning-on":"#000000","role-pro-100":"#f5dcde","role-pro-250":"#dfa6ae","role-pro-300":"#d4949f","role-pro-400":"#c06c7f",
"role-pro-450":"#b75771","role-pro-600":"#8a334f","role-pro-700":"#622337","role-pro-800":"#3c131f","role-pro-fill":"#b75771","role-pro-fill-hover":"#ab4666",
"role-pro-on":"#ffffff","role-tooltip-bg":"#000000","role-tooltip-fg":"#ffffff","fill-git-added":"#32d74b","fill-git-modified":"#ffd014","text-git-added":"#32d74b",
"text-git-removed":"#ff2c56","text-git-modified":"#ffd014","text-git-merged":"#b796ff","text-git-closed":"#ff6159","text-git-conflicting":"#fa832e","text-git-draft":"#a6a6a6",
"bg-user-message":"#d9480f","text-user-message":"#ffffff","bg-assistant-message":"#6b1a2b","text-assistant-message":"#f5e6ea"}}}
const N = '#d9480f', G = '#6b1a2b'
const BASE: ThemeSetArgs = { colors, backdrop: { color: '#000000' }, overrideColorScheme: 'dark' }
const LOOK: ThemeSetArgs = { ...BASE, style: {
  Text: { fontFamily: ['sans'], fontSize: 15, lineHeight: 23 }, Heading: { fontWeight: 'bold' },
  UserMessage: { backgroundColor: N, color: '#ffffff', radius: [20, 20, 6, 20], paddingX: 14, paddingY: 10,
    shadow: { x: 0, y: 3, blur: 10, color: '#d9480f55' } },
  AssistantMessage: { backgroundColor: G, color: '#f5e6ea', radius: [20, 20, 20, 6], paddingX: 16, paddingY: 12,
    borderColor: '#8c2a3e', borderWidth: 1, shadow: { x: 0, y: 3, blur: 10, color: '#6b1a2b66' } },
  ToolUse: { color: '#cbbfc2', backgroundColor: '#141112', radius: 10, paddingX: 8 } } }
export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    try { await $.theme.set(LOOK) } catch (err) { $.ui.log(String(err)); await $.theme.set(BASE) }
    return next(e)
  })
}
