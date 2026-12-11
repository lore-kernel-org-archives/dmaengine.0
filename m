Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024411;
	b=ljx4HJoQ/vq1bOECl5Os+i6Kph6XWmIgXAG8cTljg9SW3sPOLkJ46MSKoEdcfuO7qW8C
	 V+CqPTG15tFnRNQLT4a9YOeEhcIDGSI6OaPKXfkItC3LYYSGC9gErZUwmsYt55FFVdEJR
	 nWGNdmtBtQd4Ec38UWs7IFFssNeNJAxClSbGvXMmUoE9TPj48kKvcxF6hJr9t/dNALi0f
	 BwjRvRMr01e18RPFiYXndN4H5pN3/t4OtraJgYoFhUebBiLgCyx15ErRk9JxTYEPmeOkd
	 XSZtmS4/IJgVNf6K8W1HSB7oiJ1lA60g2jm2VvnUUj7lkrAX2xDIKU+0ooZOnGplm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=de/U3s41AeeyqWHDaFZTRY636DppezChO6+Mxg2d8RM=;
	b=BujI5FCUSa0BcAEYhPxzZRnXeOA7WljkoSWv0Wpnv8yKcdqHgReyfx3BrXWs4chQuGVc
	 mBX3MvqoRViZ0aqRGejmeX5Wm8d89vDlgIKavK6zNidaZZaK9A2Yh1oRaZPbaMp68pcng
	 ptLQ1Fu5oEnmT9X3Q/nzldfqz9pL5tqIVbDoVAS1iXVU811MnUasJYbAiuhX1VEJQ/5Vg
	 JCje5h180drDn9cX8JmDY/VjhZFcgzDkReuv8tddxuXcot3R9s7aKnXehjUSP47ojIqeP
	 5wIaZj75tEk304J96xeJ4gB21pwofQM7guzqaa6DFx2Fnn2PESpaGwD1agbHSmQpn1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5+OEED3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C30606A31A;
	Fri, 11 Dec 2026 21:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5+OEED3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D534B1F0156B;
	Fri, 11 Dec 2026 21:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024411;
	bh=de/U3s41AeeyqWHDaFZTRY636DppezChO6+Mxg2d8RM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5+OEED3RF6rTCyKx0UUjd9+0XYz8j8csfjgEvOcYBbEHdi0m22HbIbPytDdi4SGa
	 q6nqQqEPiO/FMtkoUq6AUNjcgJAnu0LgSbGfODIz3UIjhT07fZuE/sq6TM529QspPm
	 R2MuL96s9knD2KZ1VrQCD5NA6VdrF/ardXQSeSv/z6GwE5Wb8u1hjU5R/jbADqrDdB
	 RpXpCnFP5WlI7rUzc5/wBwQlVpFEalkxTahgvlCdZ2Jc+3lXIMFItSvkW1Pi+MSNHu
	 q3IW3jz2OMQFlmAxTdBobSvnWwAl64kx1fYEMN0M3o55aKAVyMUQFyqQGYtxyEUZSZ
	 gZM7SjW7B6zYA==
Message-ID: <sashiko-outbox-264634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/14] net: ipa: add IPA v2.6L initialization
 sequence support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-11-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-11-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: ipa: acquiring dev->power.lock in panic notifier can
  deadlock
- [Medium] net: ipa: unsynchronized uc_loaded/uc_powered races PM
  refcount
- [Low] net: ipa: dead version check and discarded loader lookup in
  ipa_probe()
--

commit 85c1ac5976b0d531bbc47f10767eecc71e30f4ee
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add IPA v2.6L initialization sequence support

This commit adds IPA v2.x initialization support for hardware reset and
clock configuration, BAM DMA setup, skipping GSI firmware loading and
resource groups, and registering the microcontroller panic notifier
without SMP2P.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 1e97e07dd4366..96351e03deb00 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -823,6 +846,13 @@ static int ipa_probe(struct platform_device *pdev)
>  	}
> =20
>  	loader =3D ipa_firmware_loader(dev);
> +
> +	/* IPA v2.x (BAM) has no GSI firmware to load; the loader
> +	 * specification is irrelevant.
> +	 */
> +	if (!IPA_HAS_GSI(data->version))
> +		loader =3D IPA_LOADER_SKIP;
> +
>  	if (loader =3D=3D IPA_LOADER_INVALID)
>  		return -EINVAL;
>  	if (loader =3D=3D IPA_LOADER_DEFER)

[Severity: Medium]
Can forcing IPA_LOADER_SKIP here expose an unsynchronized race on
ipa->uc_loaded and ipa->uc_powered during probe?

With loader set to IPA_LOADER_SKIP, ipa_probe() runs ipa_setup() ->
ipa_uc_check_ready() (added in commit "net: ipa: add support for IPA v2
microcontroller") after ipa_config() has already enabled the uC
interrupts and registered the modem SSR notifier.  None of
ipa_uc_check_ready(), ipa_uc_response_hdlr(), or ipa_uc_power() hold a
lock when checking or updating ipa->uc_loaded and ipa->uc_powered:

CPU0 (ipa_probe)                  CPU1 (ipa_isr_thread)
ipa_setup()
  ipa_uc_check_ready()
    ipa_uc_response_hdlr()
      if (ipa->uc_loaded) // false
      if (ipa->uc_powered) // true
                                  ipa_uc_interrupt_handler()
                                    ipa_uc_response_hdlr()
                                      if (ipa->uc_loaded) // false
                                      if (ipa->uc_powered) // true
        pm_runtime_put_autosuspend()
      ipa->uc_powered =3D false
      ipa->uc_loaded =3D true
                                        pm_runtime_put_autosuspend()
                                          <-- double put

This underflows dev->power.usage_count and invokes ipa_power_retention()
and ipa_qmi_signal_uc_loaded() twice.  Similarly, if ipa_uc_power()
blocks in pm_runtime_get_sync() while ipa_uc_response_hdlr() sets
ipa->uc_loaded, ipa_uc_power() then sets ipa->uc_powered =3D true and
leaks the proxy runtime PM reference until driver removal.

Protecting ipa->uc_loaded, ipa->uc_powered, and the associated PM state
transitions with a mutex would serialize these paths.

[ ... ]

> @@ -908,8 +942,11 @@ static int ipa_probe(struct platform_device *pdev)
>  		goto done;
> =20
>  	if (loader =3D=3D IPA_LOADER_SELF) {
> -		/* The AP is loading GSI firmware; do so now */
> -		ret =3D ipa_firmware_load(dev);
> +		/* The AP is loading GSI firmware; do so now.  IPA v2.x
> +		 * (BAM) has no GSI firmware to load.
> +		 */
> +		if (ipa->version > IPA_VERSION_2_6L)
> +			ret =3D ipa_firmware_load(dev);
>  		if (ret)
>  			goto err_deconfig;
>  	} /* Otherwise loader =3D=3D IPA_LOADER_SKIP */

[Severity: Low]
Can ipa->version > IPA_VERSION_2_6L ever be false here?

Earlier in ipa_probe(), !IPA_HAS_GSI(data->version) already forces
loader to IPA_LOADER_SKIP, so loader =3D=3D IPA_LOADER_SELF is only
reachable when ipa->version > IPA_VERSION_2_6L.  Checking
IPA_HAS_GSI(data->version) before calling ipa_firmware_loader(dev) would
avoid both the discarded lookup on IPA v2.x and this dead branch.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_smp2p.c b/drivers/net/ipa/ipa_smp2p.c
> index 331c00ad02c05..a1c0fe8247991 100644
> --- a/drivers/net/ipa/ipa_smp2p.c
> +++ b/drivers/net/ipa/ipa_smp2p.c
> @@ -122,6 +122,19 @@ static int ipa_smp2p_panic_notifier(struct notifier_=
block *nb,
> =20
>  	smp2p =3D container_of(nb, struct ipa_smp2p, panic_notifier);
> =20
> +	/* SMP2P is not used on IPA v2.x; just tell the microcontroller
> +	 * to save state, and only if the device is runtime-active (a
> +	 * panic must not wake it up).
> +	 */
> +	if (smp2p->ipa->version <=3D IPA_VERSION_2_6L) {
> +		if (pm_runtime_get_if_active(smp2p->ipa->dev) > 0) {
> +			ipa_uc_panic_notifier(smp2p->ipa);
> +			pm_runtime_put_noidle(smp2p->ipa->dev);
> +		}
> +
> +		return NOTIFY_DONE;
> +	}
> +
>  	ipa_smp2p_notify(smp2p);
> =20
>  	if (smp2p->power_on)

[Severity: Medium]
Can calling pm_runtime_get_if_active() from ipa_smp2p_panic_notifier()
deadlock the panic path?

ipa_smp2p_panic_notifier() runs on panic_notifier_list at priority
INT_MAX, after vpanic() has disabled local IRQs and preemption and
stopped all other CPUs.  pm_runtime_get_if_active() ->
pm_runtime_get_conditional() unconditionally acquires dev->power.lock,
which is a non-raw spinlock_t.

If another halted CPU or the panicking CPU already holds
dev->power.lock, the panic handler spins forever and blocks kmsg dumps,
console flush, and reboot.  On CONFIG_PREEMPT_RT, dev->power.lock is a
sleepable rt_mutex, so acquiring it with interrupts and preemption
disabled also violates atomic context rules on every panic.

Because all other CPUs are stopped and interrupts are disabled, a
lockless check such as pm_runtime_active() avoids taking
dev->power.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D11
