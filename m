Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024409;
	b=wTGEfnJvekMEEHe4SybLh7bzbLl79FykIFywKThMh6jntcM7MQXa6jHKAzzMDXr7IJvX
	 /UbKz+ghF26oNzV8QrJ/WNx7FzDHLU/cb+zy8/RYqtsrkvkn0qrB3EI/pd3ZnfkhmeybR
	 3jrKfF5Cv1eLr5x4rJVY25iqXogfG6p5/5+RKe8mcpI7wDqao2IefOw2YJY8kfibHccD/
	 yq1NU+tCXTSNzlwcKLoah8j20vQyfIzyvqddtURjvhRRJLTcR4r6OEnUhQv6pDJcCPoXX
	 0H0H5hOTJc0VnKO5kH6vGzG875lyKgolqMjgmd7kVVM7yLNYE9SKPoJ4NLK0gz9Ou0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ZjN+a6T02p7Ux6GRYtQlDQ5ffdW+kccEEyBY4nrJ6Q=;
	b=FwknSn5RbCIWQtZvCsjitgkBK/GtfK9bvkik6TIXbYXVfVuOx05fQwVLT8wB5PYwbfdE
	 06nPUXsNG6wKSH565Hnf1rS1d0wiIBJMsU34q/AeW1AskWLGFNAgrX14jOxTiRuslnhT3
	 c0IET0PzYV37FRD58MdntOiev0k78om9LSzUuOJE9yoEn/ECUDYb13K2ypbnH8XSqH+Qc
	 m9/46mUKZeorepZvjuAXqUzWV9mrKnnKZeMGeM0t0YPha08ggdDi6r2a+cOQUvpeU4Uwf
	 Z5A5OsVg/es9Gem5CbMJGxM6EE3euG7BcPHi5LLlprtMe1FZrBUKIIkHuDI+H0iXCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvvAdiMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446D7606A329;
	Fri, 11 Dec 2026 21:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvvAdiMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5CF71F01573;
	Fri, 11 Dec 2026 21:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024409;
	bh=+ZjN+a6T02p7Ux6GRYtQlDQ5ffdW+kccEEyBY4nrJ6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvvAdiMik43nIG8azaMQxoLORuP+NGkdo53aYBYZ67J5im1DfBcSbfV09dL8oBWOU
	 u9jO9LVVmuEu/pe5BYKTECHGNImft/1z/LIlpahFU6yh+UJGfiK0UkEliFd5gwEL8S
	 GFO9CDC4TWGPPu6kBTdhurf5Lk91h/cXoiI3hC1psw8+XQD8kizNl+EFjjYwHuw91i
	 gxRjijr/LNxSMYoMhXIaQL3oUfUbCqcjZre99lOKykY5wNbctb4nGobh3uugrqF2d1
	 E+VjklWkmJWvxlEej2BL6dF2f6j98dJyy20UX/oM93DqrCSJOs3O7gwjd+MhU40rTF
	 NY/aHS0kAVqaw==
Message-ID: <sashiko-outbox-264633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/14] net: ipa: add support for IPA v2
 microcontroller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-10-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-10-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: ipa: ipa_uc_check_ready() stalls QMI handshake on IPA
  v3.x+
- [Medium] net: ipa: unsynchronized uc_loaded/uc_powered races can
  corrupt runtime PM
- [Medium] net: ipa: ipa_uc_deconfig() masks UC IRQs without
  synchronize_irq() on error
- [Medium] net: ipa: unsynchronized QMI flags cause ARM64 handshake
  stall and bye race
- [Medium] net: ipa: ipa_qmi_setup() error paths fail to cancel
  init_driver_work
--

commit 8f6fbe196a85540a49224148a9cd267960ec70cc
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2 microcontroller

This commit adds the IPA v2.x microcontroller shared-memory layout via a
version-selected union, signals QMI readiness from the uC response handler
and ipa_uc_check_ready(), and quiesces uC interrupts in ipa_remove().

[ ... ]

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 334d49457d213..1e97e07dd4366 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c
> @@ -147,6 +147,14 @@ int ipa_setup(struct ipa *ipa)
> =20
>  	ipa_endpoint_default_route_set(ipa, exception_endpoint->endpoint_id);
> =20
> +	/* The uC may have signalled INIT_COMPLETED before we enabled the
> +	 * interrupt; recover that so the QMI handshake can complete.  Do
> +	 * this before the QMI setup: the service lookup there can
> +	 * immediately trigger the INIT_DRIVER request, which must see
> +	 * the up-to-date uc_loaded flag.
> +	 */
> +	ipa_uc_check_ready(ipa);
> +

[Severity: High]
Can calling ipa_uc_check_ready() unconditionally here stall the QMI handsha=
ke
on IPA v3.x+?

When the modem boots and loads the microcontroller before ipa.ko probes (or
on driver reload), IPA_MEM_UC_SHARED still holds IPA_UC_RESPONSE_INIT_COMPL=
ETED.
ipa_uc_check_ready() -> ipa_uc_response_hdlr() sets ipa->uc_loaded =3D true=
 for
all versions and calls ipa_qmi_signal_uc_loaded(), which returns early with=
out
setting ipa_qmi->uc_ready when ipa->version > IPA_VERSION_2_6L.

When ipa_qmi_setup() then runs, init_modem_driver_req() sets
req.skip_uc_load =3D 1 because ipa->uc_loaded is true, so the v3.x+ modem s=
kips
loading the uC and never sends DRIVER_INIT_COMPLETE.  Since
ipa_server_driver_init_complete() is the only path that sets ipa_qmi->uc_re=
ady
on v3.x+, ipa_qmi_ready() blocks forever and rmnet_ipa0 never comes up.

>  	/* We're all set.  Now prepare for communication with the modem */
>  	ret =3D ipa_qmi_setup(ipa);
>  	if (ret)

[Severity: Medium]
Can the error path of ipa_qmi_setup() leave ipa_qmi->init_driver_work runni=
ng
after struct ipa is freed?

Commit "net: ipa: add support for IPA v2.x commands and table init" reorder=
ed
ipa_qmi_setup() so qmi_add_lookup() runs before server_handle initializatio=
n.
If server_handle setup fails, err_client_handle_release releases and zeroes
client_handle without calling cancel_work_sync(&ipa_qmi->init_driver_work),
and ipa_probe() frees struct ipa:

CPU0                                  CPU1
ipa_qmi_setup()
  qmi_add_lookup()
                                      ipa_client_new_server()
                                        schedule_work(&init_driver_work)
  qmi_add_server() -> error
  qmi_handle_release(&client_handle)
  memset(&client_handle, 0, ...)
ipa_probe() -> kfree(ipa)
                                      ipa_client_init_driver_work()
                                        ... <-- use-after-free

[ ... ]

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 3a28c0cf691da..3408047beba20 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -135,6 +135,18 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_q=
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
Are the unsynchronized bool flags in ipa_qmi_ready() really limited to
deferring until the next event or duplicating INIT_COMPLETE?

On weakly ordered ARM/ARM64 CPUs, neither ipa_qmi_signal_uc_loaded() nor
ipa_client_init_driver_work() (or ipa_server_indication_register()) has a l=
ock
or smp_mb() between storing its flag and reading the peer's flag:

CPU0 (ipa_isr_thread)                 CPU1 (system_wq)
ipa_qmi_signal_uc_loaded()            ipa_client_init_driver_work()
  uc_ready =3D true                       modem_ready =3D true
  ipa_qmi_ready()                       ipa_qmi_ready()
    if (!modem_ready) // sees false       if (!uc_ready) // sees false
      return; <-- handshake stalls          return;

Because the initial boot events are one-shot and the modem waits for
INIT_COMPLETE, no next modem event arrives and rmnet_ipa0 never comes up.

In addition, ipa_isr_thread() now runs concurrently with ipa_server_bye() on
server_handle.wq: ipa_qmi_ready() can pass the flag checks just before
ipa_server_bye() zeroes modem_sq and resets the flags, sending an indication
to a zeroed sockaddr_qrtr, leaving indication_sent true for the next boot, =
or
calling ipa_modem_start() after shutdown.  A lock only needs to protect the
flag transitions and snapshot modem_sq before releasing it for QMI sends and
ipa_modem_start().

> diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
> index dc7e92f2a4fbb..e6dfbb1a1def3 100644
> --- a/drivers/net/ipa/ipa_uc.c
> +++ b/drivers/net/ipa/ipa_uc.c

[ ... ]

> @@ -153,20 +173,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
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
Can concurrent calls to ipa_uc_response_hdlr() and ipa_uc_power() corrupt t=
he
runtime PM usage count?

ipa_config() enables IPA_IRQ_UC_1 and registers the SSR notifier before
ipa_setup() calls ipa_uc_check_ready(), so ipa_setup() and ipa_isr_thread()
can enter ipa_uc_response_hdlr() concurrently after ipa_uc_power() has set
ipa->uc_powered =3D true:

CPU0 (ipa_setup)                      CPU1 (ipa_isr_thread)
ipa_uc_check_ready()
  ipa_uc_response_hdlr()              ipa_uc_response_hdlr()
    if (ipa->uc_loaded) // false        if (ipa->uc_loaded) // false
    if (!ipa->uc_powered) // false      if (!ipa->uc_powered) // false
    pm_runtime_put_autosuspend(dev)     pm_runtime_put_autosuspend(dev)
                                          <-- usage count underflow

The double put can prematurely gate IPA clocks while hardware is active.

In the other direction, ipa_uc_power() sleeps in pm_runtime_get_sync() betw=
een
checking ipa->uc_loaded and setting ipa->uc_powered =3D true.  If
ipa_uc_response_hdlr() runs during that window, it skips the put and sets
uc_loaded =3D true, and the unconditional ipa->uc_powered =3D false outside=
 the
else branch can even overwrite true back to false, permanently leaking the
proxy runtime PM reference past ipa_uc_deconfig().

[ ... ]

> @@ -189,6 +219,22 @@ void ipa_uc_config(struct ipa *ipa)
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
> +	if (UC_FIELD(ipa, response) !=3D IPA_UC_RESPONSE_INIT_COMPLETED)
> +		return;
> +
> +	/* Run the normal response handler, which deals with the power
> +	 * reference, the uc_loaded flag and signalling the QMI layer.
> +	 */
> +	ipa_uc_response_hdlr(ipa);
> +}
> +
>  /* Inverse of ipa_uc_config() */
>  void ipa_uc_deconfig(struct ipa *ipa)

[Severity: Medium]
Should ipa_uc_deconfig() call ipa_interrupt_uc_quiesce() instead of only
masking IPA_IRQ_UC_1 and IPA_IRQ_UC_0?

On the ipa_config() (err_uc_deconfig) and ipa_probe() (err_deconfig) error
paths, ipa_uc_deconfig() runs without a prior ipa_interrupt_uc_quiesce().
Because ipa_isr_thread() caches interrupt->enabled at entry, an in-flight
handler can still execute ipa_uc_response_hdlr() concurrently with
ipa_uc_deconfig().

Since ipa_uc_response_hdlr() now enables power retention even when uc_power=
ed
is false, it can call ipa_power_retention(ipa, true) after ipa_uc_deconfig()
observes uc_loaded =3D=3D false, leaving power retention enabled after probe
failure (or double-calling pm_runtime_put_autosuspend() when uc_powered is
true).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D10
