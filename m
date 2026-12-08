Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734030;
	b=YysjBQP4rSUdTET7SBZ0dHLZWSWLJUa0z7ztOBw6frjpyWPmgl+V5Gm6WWJopbNYe7qz
	 GvsjSeW/QwRdlY+xWMw3/gUSLsKJdfT+bowDwVz2ry5rV72ir9GG/yhk6S9iM5EDKF60b
	 EmDlkfu++sv9yQ7yyBd5e2KkOaHFXSFCqe7wO5l0QyqL6zvBDmbbvQ36FFS1vMP4lTc3P
	 g9PK0xn2ZXSdm0XAlU21xdkETEbQzLt56nHMmX6QiULX0+j87CQ22cYSFIigkEi3xFt2Y
	 VaZlMnjtlEQQfHz1+P1EKADj/N8cWDCI5DyhLm+fpFswDMi9wVxDXc/TcAd3A12NWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mLyE2hHccjYhQxbRQD7lPQGN5TsUNYTwYDId25wtKuA=;
	b=npccJuQnxSrXyDUsIk0wjNQLg9QX6dibo9MA4nAT637RyIul4fNeKU7xdmtn4UXjZuvq
	 v1ODgbnEom6D7NXAPyf70mJShng2CBvkX3CQgCc0R2l6No/SRTIO1pAJSNxKRjONqlSVJ
	 5H1P8tEfXPiT5I/1K0vSX637JDB8jMakvfs2k3VZw76MGwpcwIN+8gTHQWdn8yd9gXDHu
	 vHW4zfhzNUicnbxh3Fg/uFJbMvovhIBWOqd9xU83QMHmx6vW1ZI/zslBGS8sZFcVvHvK4
	 7Uwv0ticIFTPViuhXbaeXHHfp2TLxOG4a1j62M8GCfiLK5t2aWYwvX/IGFyAd/XsdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N48GlIty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10BC606A69E;
	Tue,  8 Dec 2026 12:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N48GlIty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897071F00936;
	Tue,  8 Dec 2026 12:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734029;
	bh=mLyE2hHccjYhQxbRQD7lPQGN5TsUNYTwYDId25wtKuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N48GlIty0WluQm/xMBNEzIqfFwvKscqMuuq0KMqj8AyeVc8AcIQX9B7ntzMm15Nif
	 UmohrZ5ofIt/DWJ9MhcmLyKcG6tm2/elZo4ucguNitkN2t5Ux4eEwlaQDSncvS96HY
	 ZwQERaoSdVjPr8bUWMlVyG24X4Y4AMkLTLJqlVL6X+ZA2o5f4Rk1JiY5XWuJAoRwRp
	 PsPETPJC8fFAZxvnc3WGwTOapb7c+y5ddAGzjYomFAdHI017nh3pL9phJpkUJlaTvj
	 G5oQilF8aG8jqN2DPARvTRerhCQIDGWT6iL5DzRJGozUdqap9dFtTJWQakblZHWZM7
	 1EVSq+cHeflPQ==
Message-ID: <sashiko-outbox-256513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/16] net: ipa: add support for IPA v2 microcontroller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-12-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-12-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:47:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: ipa: ipa_interrupt_uc_quiesce() runs after
  ipa_modem_stop() in teardown
- [Medium] net: ipa: ipa_uc_check_ready() after ipa_qmi_setup() races on
  uc_loaded
- [Medium] net: ipa: unsynchronized QMI flags cause handshake stall and
  bye race
- [Medium] net: ipa: ipa_uc_check_ready() leaks uc_powered PM ref and
  races on uc_loaded
- [Medium] net: ipa: ipa_uc_power() misses uc_loaded check and leaks PM
  ref on SSR
- [Low] net: ipa: incomplete changelog and inaccurate v2 shared-area
  offset docs
--

commit 40692bc34801288f7c971b7b22a7d8db1340d9c4
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for IPA v2 microcontroller
>
> IPA v2.x uses the same AP/microcontroller shared memory block as v3.x,
> but without the high 32 bits of the command parameter: from response
> onward its members sit four bytes lower, and the reserved fields are
> placed differently.  Add a v2 arm to the ipa_uc_mem_area union and
> access members through the UC_FIELD() macro, which selects the arm
> matching the IPA version.
>
> Also signal QMI readiness from the microcontroller response handler.
> With IPA v2.x the modem does not send a DRIVER_INIT_COMPLETE request,
> so the uC INIT_COMPLETED response is the only source of uc_ready;
> without the signal the QMI handshake never completes and the netdev
> never comes up.
>
> This adds the first IPA IRQ-thread -> QMI edge, so quiesce the
> microcontroller interrupts (mask them and synchronize_irq()) in
> ipa_teardown() before the QMI handles are released: a response
> interrupt landing after the release would reach released handles, or
> restart the netdev after ipa_remove() has stopped it.
>
> Document the two layouts in the kernel-doc for the union, and note in
> ipa_qmi_ready() that the handshake flags are updated from several
> contexts without a lock.
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
Does the commit message omit two cross-version behavioral changes?  It does
not mention adding ipa_uc_check_ready() (called unconditionally from
ipa_setup() on all IPA versions) or changing ipa_uc_response_hdlr() across
all versions to accept IPA_UC_RESPONSE_INIT_COMPLETED without uc_powered
and ignore duplicates once uc_loaded is set.

Also, both the commit message and the union ipa_uc_mem_area kernel-doc in
drivers/net/ipa/ipa_uc.c say that v2.x members from response onward sit
four bytes lower than in v3.x.  Because the v2 struct inserts reserved3
after event_param, only response through event_param are shifted;
first_error_address onward sit at the same offsets in both layouts.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 1b74943353b67..3c05fadbd4522 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c
> @@ -152,6 +152,11 @@ int ipa_setup(struct ipa *ipa)
>  	if (ret)
>  		goto err_default_route_clear;
> =20
> +	/* The uC may have signalled INIT_COMPLETED before we enabled the
> +	 * interrupt; recover that so the QMI handshake can complete.
> +	 */
> +	ipa_uc_check_ready(ipa);
> +
>  	ipa->setup_complete =3D true;
> =20
>  	dev_info(dev, "IPA driver setup completed successfully\n");

[Severity: Medium]
Can calling ipa_uc_check_ready() after ipa_qmi_setup() race with
init_driver_work on ipa->uc_loaded?

When the modem and microcontroller are already running before probe,
qmi_add_lookup() inside ipa_qmi_setup() can immediately trigger
ipa_client_new_server() and schedule init_driver_work:

CPU0 (ipa_setup)                    CPU1 (system_wq)
ipa_qmi_setup()
  qmi_add_lookup()
                                    ipa_client_init_driver_work()
                                      init_modem_driver_req()
                                        req.skip_uc_load =3D ipa->uc_loaded
                                        <-- reads false (sends 0)
ipa_uc_check_ready()
  ipa->uc_loaded =3D true

In addition, calling ipa_uc_check_ready() here allows it to invoke
ipa_modem_start() while ipa->setup_complete is still false, so a concurrent
QCOM_SSR_BEFORE_SHUTDOWN notifier would skip ipa_modem_crashed().  Calling
ipa_uc_check_ready() before ipa_qmi_setup() avoids both races, as
ipa_qmi_setup() preserves uc_ready and ipa_uc_deconfig() already unwinds
ipa_power_retention() on failure.

[ ... ]

> @@ -182,6 +187,16 @@ static void ipa_teardown(struct ipa *ipa)
>  	/* We're going to tear everything down, as if setup never completed */
>  	ipa->setup_complete =3D false;
> =20
> +	/* Quiesce the microcontroller interrupts before releasing the QMI
> +	 * handles: on v2.x the UC response handler is what signals the QMI
> +	 * layer (uc_ready), so a response interrupt landing after
> +	 * ipa_qmi_teardown() would reach released handles - or worse,
> +	 * restart the netdev after ipa_remove() has stopped it and freed
> +	 * the IPA structure.  ipa_uc_deconfig() runs later and tolerates
> +	 * the interrupts already being masked.
> +	 */
> +	ipa_interrupt_uc_quiesce(ipa);
> +
>  	ipa_qmi_teardown(ipa);

[Severity: Medium]
Can ipa_uc_response_hdlr() still restart the modem netdev after
ipa_modem_stop() and cause a use-after-free on struct ipa?

In ipa_remove(), ipa_modem_stop() runs and leaves ipa->modem_state in
IPA_MODEM_STATE_STOPPED before ipa_teardown() calls
ipa_interrupt_uc_quiesce():

CPU0 (ipa_remove)                   CPU1 (ipa_isr_thread)
ipa_modem_stop(ipa)
ipa_teardown(ipa)
  ipa_interrupt_uc_quiesce(ipa)
    synchronize_irq(...)            ipa_uc_response_hdlr()
                                      ipa_qmi_signal_uc_loaded()
                                        ipa_qmi_ready()
                                          ipa_modem_start(ipa)
                                            register_netdev()
kfree(ipa)  <-- netdev still holds pointers to freed ipa (use-after-free)

Because ipa_remove() never calls ipa_modem_stop() again before kfree(ipa),
the newly registered rmnet_ipa0 netdev is left with dangling pointers to
ipa.  Also, if ipa_uc_response_hdlr() is already inside register_netdev()
when ipa_remove() calls ipa_modem_stop(), ipa_modem_stop() fails with
-EBUSY and aborts removal, leaking all IPA resources.  Quiescing UC
interrupts before ipa_modem_stop() in ipa_remove() would close this window.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index da59e3765ffe7..7a9ec2c9f086c 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -120,6 +120,18 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_q=
mi)
>   * with the AP sending the modem an INIT_DRIVER request.  Within
>   * that request, the uc_loaded flag will be zero (false) for an
>   * initial boot, non-zero (true) for a subsequent (SSR) boot.
> + *
> + * Concurrency: the handshake flags are plain bools updated from
> + * several contexts without a lock - the QMI handle workqueues (the
> + * server callbacks and init_driver_work), probe (ipa_uc_check_ready())
> + * and the IPA UC interrupt thread (ipa_qmi_signal_uc_loaded()).  The
> + * handshake is one-shot and the flag transitions are effectively
> + * set-or-clear-once, so a racing update can at worst defer operation
> + * until the next modem event or send the INIT_COMPLETE indication
> + * twice.  Fully serializing ipa_qmi_ready() would require holding a
> + * lock across ipa_modem_start() and the data-format negotiation,
> + * which the QMI workqueues can also reach; the flags are deliberately
> + * left unsynchronized.
>   */
>  static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
>  {

[Severity: Medium]
Can leaving the QMI handshake flags unsynchronized permanently stall the
handshake on ARM/ARM64 or race with ipa_server_bye()?

On weakly ordered ARM/ARM64 CPUs, plain stores and loads of modem_ready,
uc_ready, and indication_requested can be reordered across contexts:

CPU0 (init_driver_work)             CPU1 (ipa_isr_thread)
ipa_qmi->modem_ready =3D true         ipa_qmi->uc_ready =3D true
ipa_qmi_ready()                     ipa_qmi_ready()
  if (!ipa_qmi->uc_ready)             if (!ipa_qmi->modem_ready)
    return;  <-- reads false            return;  <-- reads false

Because the initial handshake events are one-shot, no further modem event
arrives and rmnet_ipa0 never comes up.  The same reordering can occur
between ipa_server_indication_register() and ipa_qmi_signal_uc_loaded().

Additionally, ipa_server_bye() runs on server_handle.wq and zeroes
ipa_qmi->modem_sq while clearing modem_ready, indication_requested, and
indication_sent.  A concurrent ipa_qmi_signal_uc_loaded() -> ipa_qmi_ready()
can pass a torn or zeroed modem_sq to qmi_send_indication(), leave
indication_sent true for the next boot, or call ipa_modem_start() after
modem shutdown.  A lock only needs to protect the flag updates/checks and
snapshot modem_sq before releasing it prior to sending the indication or
calling ipa_modem_start().

> diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
> index dc7e92f2a4fbb..d127f21f4eee6 100644
> --- a/drivers/net/ipa/ipa_uc.c
> +++ b/drivers/net/ipa/ipa_uc.c

[ ... ]

> @@ -153,20 +170,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
>  	 * We can drop the power reference taken in ipa_uc_power() once we
>  	 * know the microcontroller has finished its initialization.
>  	 */
> -	switch (shared->response) {
> +	switch (response) {
>  	case IPA_UC_RESPONSE_INIT_COMPLETED:
> -		if (ipa->uc_powered) {
> -			ipa->uc_loaded =3D true;
> -			ipa_power_retention(ipa, true);
> +		if (ipa->uc_loaded)
> +			break;
> +		/* The modem can boot (and load the microcontroller) before
> +		 * this driver probes, in which case no SSR "before powerup"
> +		 * event has set uc_powered.  The uC-ready signal is what
> +		 * completes the IPA QMI handshake on v2.x, so accept it
> +		 * regardless, and only drop the power reference if we
> +		 * actually took one.
> +		 */
> +		if (!ipa->uc_powered)
> +			dev_dbg(dev, "uC ready before modem powerup event\n");
> +		else
>  			(void)pm_runtime_put_autosuspend(dev);
> -			ipa->uc_powered =3D false;
> -		} else {
> -			dev_warn(dev, "unexpected init_completed response\n");
> -		}
> +		ipa->uc_powered =3D false;
> +		ipa->uc_loaded =3D true;
> +		ipa_power_retention(ipa, true);
> +		dev_dbg(dev, "microcontroller ready; signalling QMI\n");
> +		ipa_qmi_signal_uc_loaded(ipa);
>  		break;

[Severity: Medium]
Does allowing ipa->uc_loaded to become true without ipa_uc_power() leak a
runtime PM reference on the first modem SSR?

When the modem booted before probe, ipa->uc_loaded becomes true here (or in
ipa_uc_check_ready()) while the static bool already in ipa_uc_power() is
still false.  On the first modem SSR, ipa_modem_notify() calls
ipa_uc_power(), which only checks already and acquires a proxy reference
via pm_runtime_get_sync().

Because ipa->uc_loaded is already true, init_modem_driver_req() sends
skip_uc_load =3D 1 (and even if INIT_COMPLETED arrived, ipa_uc_response_hdl=
r()
now breaks immediately on ipa->uc_loaded), so the reference leaks until
ipa_uc_deconfig() at driver removal and prevents IPA autosuspend.  Checking
ipa->uc_loaded alongside already in ipa_uc_power() would prevent this.

[ ... ]

> @@ -189,6 +216,25 @@ void ipa_uc_config(struct ipa *ipa)
>  	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
>  }
> =20
> +/* Pick up a uC INIT_COMPLETED response that arrived before this driver
> + * enabled its interrupt (for example, the modem booted long before ipa.=
ko
> + * was loaded).  The response stays in the shared area until the AP writ=
es
> + * a new command, so it can be recovered here.
> + */
> +void ipa_uc_check_ready(struct ipa *ipa)
> +{
> +	if (ipa->uc_loaded)
> +		return;
> +
> +	if (UC_FIELD(ipa, response) !=3D IPA_UC_RESPONSE_INIT_COMPLETED)
> +		return;
> +
> +	dev_dbg(ipa->dev, "uC INIT_COMPLETED found in shared area\n");
> +	ipa->uc_loaded =3D true;
> +	ipa_power_retention(ipa, true);
> +	ipa_qmi_signal_uc_loaded(ipa);
> +}

[Severity: Medium]
Can ipa_uc_check_ready() leak the proxy runtime PM reference acquired by
ipa_uc_power() and race with ipa_uc_response_hdlr()?

ipa_config() enables IPA_IRQ_UC_1 and registers the SSR notifier before
ipa_setup() runs.  If QCOM_SSR_BEFORE_POWERUP calls ipa_uc_power() and the
uC writes INIT_COMPLETED to shared SRAM before ipa_isr_thread() runs:

CPU0 (ipa_setup)                    CPU1 (ipa_isr_thread)
[ipa_uc_power() set uc_powered]
ipa_uc_check_ready()
  response =3D=3D INIT_COMPLETED
  ipa->uc_loaded =3D true
                                    ipa_uc_response_hdlr()
                                      if (ipa->uc_loaded)
                                        break;  <-- skips pm_runtime_put

Because ipa_uc_check_ready() does not check or clear ipa->uc_powered or
call pm_runtime_put_autosuspend(), the runtime PM reference stays elevated
until ipa_uc_deconfig(), preventing IPA autosuspend.  In addition, with
IPA_IRQ_UC_1 already enabled, ipa_uc_check_ready() and
ipa_uc_response_hdlr() can race concurrently on plain bool ipa->uc_loaded
and call ipa_power_retention(ipa, true) and ipa_qmi_signal_uc_loaded()
twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D12
