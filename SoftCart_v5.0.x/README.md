# SoftCart v5.0.x — PlugnPay Payment Module

Package for Mercantec SoftCart **5.0**. Checkout collects card data on the storefront and authorizes through PlugnPay Remote API (`pnpremote.cgi`).

## Choose a module

| | Perl | Windows NT | FreeBSD 4.11 | Solaris |
|---|---|---|---|---|
| Download | [softcart_5.0_perl_api_module.zip](./softcart_5.0_perl_api_module.zip) | [softcart_5.0_winnt_api_module.zip](./softcart_5.0_winnt_api_module.zip) | [softcart_5.0_freebsd411_api_module.zip](./softcart_5.0_freebsd411_api_module.zip) | [softcart_5.0_solaris_api_module.zip](./softcart_5.0_solaris_api_module.zip) |
| Source | [src/perl/](./src/perl/) | [src/winnt/](./src/winnt/) | [src/freebsd/](./src/freebsd/) | [src/solaris/](./src/solaris/) |
| CCAuth program | `pnpsoftcart.pl` | `pnpsoftcart.exe` | `pnpsftremote_bsd411.exe` | `pnpsftcrt_solaris.exe` |
| Card data on your server | Yes (requires SSL + PCI-aware handling) | Yes | Yes | Yes |
| Status | Current when Perl 5 + LWP are available | Current for NT/IIS SoftCart hosts | Current for FreeBSD 4.11 binaries | Current for Solaris binaries |

## Remote API

- Quick install: [INSTALL.txt](./INSTALL.txt)
- Original vendor notes: [src/perl/README.txt](./src/perl/README.txt), [src/winnt/README.txt](./src/winnt/README.txt), [src/freebsd/README.txt](./src/freebsd/README.txt), [src/solaris/README.SOLARIS.txt](./src/solaris/README.SOLARIS.txt)

SoftCart invokes the CCAuth program with a tab-delimited order. `pnpsoftcart.tpl` maps cart tokens (card number, amount, addresses) onto PlugnPay Remote API fields. The helper posts to `https://pay1.plugnpay.com/payment/pnpremote.cgi` and returns `approved` / `error` / `authnumber` to SoftCart.

### Requirements

- Mercantec SoftCart **5.0** (store config typically `scstore.cfg`)
- Files installed in the SoftCart `cgi-bin` directory
- Storefront SSL in production (card data is collected on your server)
- **Perl package:** Perl 5.001+, `LWP::UserAgent`, `Time::Local` (see `pnpremote.pm` 1.4)
- **Windows NT:** `pnpsoftcart.exe` plus `SSLPostLib.DLL` in `cgi-bin`
- **FreeBSD / Solaris:** matching compiled binary for that OS

### Install steps

1. Download the zip for your host (or copy from `src/`).
2. Place the package files in SoftCart `cgi-bin`.
3. Edit `pnpsoftcart.cfg` with a text editor. Keys and values must be separated by a **tab**.
   - `publisher-name` → PlugnPay username
   - `publisher-password` → Remote Client Password from PlugnPay Merchant Admin
   - `publisher-email` → merchant confirmation address
4. Add (or replace) these lines in `scstore.cfg`, using tabs and the real path to `cgi-bin`:

       CCAuthProgram	./cgi-bin/<program>
       CCAuthConfig	./cgi-bin/pnpsoftcart.cfg
       CCAuthTemplate	./cgi-bin/pnpsoftcart.tpl

5. Comment out any previous `CCAuth*` processor lines.
6. Test checkout before going live. On Windows NT, leave `mode	debug` in `pnpsoftcart.cfg` for tests; comment it out for production.

### Configuration notes

- **Tabs, not spaces** in `pnpsoftcart.cfg` and `scstore.cfg`.
- `publisher-password` is required. Every uncommented cfg key is sent on the Remote API POST (Perl and the compiled helpers). Get the value from PlugnPay Merchant Admin → Remote Client Password.
- Paths may be relative or absolute; if the helper does not run, try the other style.
- Optional `app-level` (1, 4, or 5) controls AVS approval (see PlugnPay integration docs).
- `dontsndanymail` / `dontsndmail` suppress PlugnPay emails. The Perl sample config ships with `dontsndanymail` enabled. To use PlugnPay mail instead of SoftCart mail, comment out the `rcptmail.exe` line in `scstore.cfg`.
- Perl sets `easycart=1` in the helper. The Solaris `pnpsoftcart.cfg` also includes `easycart	1`.
- Original vendor READMEs use slightly different binary names than the files in the zip; use the filenames that are actually in the package (listed in the table above).

Mindspring / Earthlink previously had its own folder; that archive matched the Perl package exactly.

## Development layout

```
SoftCart_v5.0.x/
  README.md
  INSTALL.txt
  softcart_5.0_perl_api_module.zip
  softcart_5.0_winnt_api_module.zip
  softcart_5.0_freebsd411_api_module.zip
  softcart_5.0_solaris_api_module.zip
  src/
    perl/       # pnpsoftcart.pl, pnpremote.pm, cfg, tpl
    winnt/      # pnpsoftcart.exe, SSLPostLib.DLL, cfg, tpl
    freebsd/    # pnpsftremote_bsd411.exe, cfg, tpl
    solaris/    # pnpsftcrt_solaris.exe, cfg, tpl
  t/
    publisher_password.t
```

Run Perl tests:

```bash
prove SoftCart_v5.0.x/t
```
