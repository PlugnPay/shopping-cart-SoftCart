# Shopping Cart - SoftCart Payment Modules

Easy to install payment configuration for Mercantec SoftCart.
Card-not-present authorization via PlugnPay Remote API (`pnpremote.cgi`). Card data is collected on your SoftCart storefront.

## Downloads by SoftCart version

### SoftCart v5.0.x (current — SoftCart 5.0)

* **Remote API (Perl)** — readable source; recommended when Perl 5 + LWP are available
  - [Download](./SoftCart_v5.0.x/softcart_5.0_perl_api_module.zip)
  - Source: [./SoftCart_v5.0.x/src/perl/](./SoftCart_v5.0.x/src/perl/)
  - Docs: [package README](./SoftCart_v5.0.x/README.md) · [INSTALL.txt](./SoftCart_v5.0.x/INSTALL.txt)
* **Remote API (Windows NT)** — compiled `pnpsoftcart.exe`
  - [Download](./SoftCart_v5.0.x/softcart_5.0_winnt_api_module.zip)
  - Source: [./SoftCart_v5.0.x/src/winnt/](./SoftCart_v5.0.x/src/winnt/)
* **Remote API (FreeBSD 4.11)** — compiled `pnpsftremote_bsd411.exe`
  - [Download](./SoftCart_v5.0.x/softcart_5.0_freebsd411_api_module.zip)
  - Source: [./SoftCart_v5.0.x/src/freebsd/](./SoftCart_v5.0.x/src/freebsd/)
* **Remote API (Solaris)** — compiled `pnpsftcrt_solaris.exe`
  - [Download](./SoftCart_v5.0.x/softcart_5.0_solaris_api_module.zip)
  - Source: [./SoftCart_v5.0.x/src/solaris/](./SoftCart_v5.0.x/src/solaris/)

Package overview: [./SoftCart_v5.0.x/README.md](./SoftCart_v5.0.x/README.md)

The former **Mindspring / Earthlink** zip was a byte-for-byte copy of the Perl package and is not shipped separately.

## Installation

For complete instructions, open the README inside the zip (or the linked docs above).

### SoftCart 5.0.x — Remote API

1. Download the zip for your host OS (Perl, Windows NT, FreeBSD 4.11, or Solaris).
2. Copy the package files into the SoftCart `cgi-bin` directory.
3. Edit `pnpsoftcart.cfg`: set `publisher-name` (PlugnPay username), `publisher-password` (Remote Client Password from Merchant Admin), and `publisher-email`. Use a **tab** between each key and value (not spaces).
4. In the store config (`scstore.cfg` by default), set `CCAuthProgram`, `CCAuthConfig`, and `CCAuthTemplate` to those files. Comment out any existing processor lines (for example CyberCash).

- Quick install: [SoftCart_v5.0.x/INSTALL.txt](./SoftCart_v5.0.x/INSTALL.txt)

## Usage

### Remote API

* SoftCart collects payment data on the storefront (increases PCI scope). HTTPS is required in production.
* The CCAuth program posts an authorization to `https://pay1.plugnpay.com/payment/pnpremote.cgi`.
* Configure `publisher-name`, `publisher-password` (Remote Client Password), and `publisher-email` in `pnpsoftcart.cfg`. Optional fields include `app-level` (AVS) and email-suppression flags (`dontsndmail` / `dontsndanymail`).
* Windows NT package: set `mode` to `debug` for gateway testing; comment it out for production.
* Capture / void / refund are done in PlugnPay Merchant Admin when the gateway auth is auth-only.
* Compatible with Mercantec SoftCart **5.0** (`scstore.cfg` / `CCAuth*` settings).

## Repository layout

```
shopping-cart-SoftCart/
  README.md
  SoftCart_v5.0.x/            # current (5.0) — Remote API by host OS
    README.md
    INSTALL.txt
    softcart_5.0_perl_api_module.zip
    softcart_5.0_winnt_api_module.zip
    softcart_5.0_freebsd411_api_module.zip
    softcart_5.0_solaris_api_module.zip
    src/                      # perl / winnt / freebsd / solaris
```

### Running tests (Perl Remote API helper)

```bash
prove SoftCart_v5.0.x/t
```


## Support

Provided AS IS. See [PlugnPay docs](https://docs.plugnpay.com/) and the module README for integration details.
