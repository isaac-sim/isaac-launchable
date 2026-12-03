# Project maintenance

- Make targeted, simple changes. Favor legibility and reuse; touch as little as needed.
- Reuse upstream Isaac Lab examples and viewer clients rather than adding custom visualization code.

## Testing

- Test implementation changes on the local machine before deploying them to Brev. Test any fixes found on Brev locally before redeploying.
- For container or viewer changes, build the affected images, validate Compose selections, and run an upstream example. Check VSCode, actual Kit video, and Viser scene updates as applicable.
- Check Kit-to-kitless and kitless-to-Kit switching. In the full container, check both viewers together on a supported task.
- On Brev, test through the existing Secure Link, including WebSocket connections.
- Test a full Brev instance stop/start for each affected container selection. Verify that services return automatically, the selected variant and workspace files persist, and viewers work after relaunching the example. A container restart alone is not this test.
- Report what was tested and any checks that remain blocked or incomplete.

## Brev boundaries and cleanup

- Use only the Brev instance designated by the user.
- Never open additional instance ports or change firewall/security-group rules. Use the existing SSH connection, Secure Link, and configured streaming ports.
- Deploy this repository only. Small temporary test scaffolding is allowed; do not upload unrelated projects, dependencies, or artifacts. Keep scaffolding minimal and clean it up afterward.
- Preserve existing user work before replacing containers.
- When finished using a Brev instance, stop it to avoid unnecessary charges and verify that Brev reports it as stopped. Do not delete the instance.
