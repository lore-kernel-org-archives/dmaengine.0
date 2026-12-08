Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734028;
	b=b9NtJOoMXCA+4dHDxygxGo42fD3cSMQCnaWVxzcfCw9RWZGF5RJJAiJSu4KYg/kO/Y81
	 WFcf3k4hEFIHUiCRgmTntNy7jpQapNPZD6U72xeGdUPwT7taM3rigrGFXUIyp+CI1Vo3r
	 DjtUzNxdrMwRVKrTc6x0DeWS7iWQNTwL6wK+Qw0qaILVjJSFgPtEgzBGAOhs2J2Cb7HYi
	 fDFPB8gi92XXbcIylti/96Qhfrw+mWhszYXI/hRblfoIncGEA9Xyv0gfXelsFi918MIhn
	 Vgfdom2V3Bv0j2QGPQCfCoH8fY4d6wJiJSvEq6dMxVhiXJdCMhSdx1OSZjFs9wTRUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u0+IpMpwFrwfNOMFAgRisi4bk2vbaF95y6WDeSaK+xo=;
	b=jQ1hDn3qQlP4KMXmwycTP7Xe6QRT8mcen74A1IvSEYa4vIBkNi+BY6rG9uiQYjHGvK9k
	 Nz7kqOPlwRiWGKJoc42NEaIoI8Y+Zje5xiqKeK3RrfTtsxGSH+KoPfioCAeIZeBC+OXBd
	 7BpkV2/XHzK913b8uFk5LHUPCc3vPHhKI7jkcJnzFsqON7reMrQL651RZVE7FVh+fDSAp
	 r1qTkyPvfmlWd+O1CIGJaVnHSNEsDBBHCkb4ZO0CdQQsmKdrzzZCAftKJZf91OJbYrPze
	 M/Lh5xh4YtaCUEVoEdZmy2SmnUUc0IVr8VR2XDXaWElZQ19QWJsyQ0WwHzxqiSZTqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVOkLa09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C09E606A687;
	Tue,  8 Dec 2026 12:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVOkLa09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFA31F00A12;
	Tue,  8 Dec 2026 12:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734028;
	bh=u0+IpMpwFrwfNOMFAgRisi4bk2vbaF95y6WDeSaK+xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVOkLa09TdmRh085VgHarwZOd39h3jSG5Nh+i8dAM1cVZZb3EnOwf96wW8mW4GLdS
	 KnLNXL/yOoBznB7syxUP63HsbXpr59VSqm4qQTMFTqC2rcY7GTSaWbKU3FvHJJTAVk
	 ZCs1bDCvRVsaPAWXlBbIRftbdMv6QM25FDHoJSsVN0esO3XtwAp315QBb9TNZHGght
	 TP7VPdIvKZjK3JKatATehTwE9ocUeY6h0h72Ecmp5vihZVqA09MZSCzK4jxACrRvaQ
	 udEBk1eCDXZAy0T7bOTkZEuhKWpK4o3j0FcHZ2kqog6y2fNdDMo9G2H14PnYcwsCl+
	 DF6ZQFSnwCwgQ==
Message-ID: <sashiko-outbox-256511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/16] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-10-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-10-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: ipa: ipa_qmi_signal_uc_loaded() races with
  ipa_modem_stop() on remove
- [Medium] net: ipa: unsynchronized QMI handshake state in
  ipa_qmi_signal_uc_loaded()
- [Low] net: ipa: empty commit message body for IPA v2.x QMI changes
--

commit f01add961592c3a1f822523a6fe2585653706de5
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for IPA v2.x in the driver's QMI interface
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message body is empty.  It would help reviewers and future
readers to explain why IPA v2.x populates zip_tbl_info in
init_modem_driver_req() and why ipa_qmi_signal_uc_loaded() is added
(including that its caller is wired up in a later patch).

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..57f15a25e4aef 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> @@ -520,6 +525,22 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	return ret;
>  }
> =20
> +/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
> + * request to the AP.  We start operation as soon as the
> + * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
> + */
> +void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +
> +	/* This is needed only on IPA v2.x */
> +	if (ipa->version > IPA_VERSION_2_6L)
> +		return;
> +
> +	ipa_qmi->uc_ready =3D true;
> +	ipa_qmi_ready(ipa_qmi);
> +}
> +
>  /* Tear down IPA QMI handles */
>  void ipa_qmi_teardown(struct ipa *ipa)
>  {

[Severity: Medium]
Can ipa_qmi_signal_uc_loaded() race with ipa_remove() and leave a
registered net_device pointing at freed struct ipa?

In ipa_remove(), ipa_modem_stop() runs before ipa_teardown(), where
commit "net: ipa: add support for IPA v2 microcontroller" places
ipa_interrupt_uc_quiesce().  Because ipa_modem_stop() leaves
ipa->modem_state at IPA_MODEM_STATE_STOPPED, an in-flight UC interrupt
can still call ipa_modem_start() before quiescing finishes:

CPU0 (ipa_remove)                   CPU1 (ipa_isr_thread)
ipa_modem_stop(ipa)
  state =3D=3D IPA_MODEM_STATE_STOPPED
ipa_teardown(ipa)
  ipa_interrupt_uc_quiesce(ipa)
    synchronize_irq()               ipa_uc_response_hdlr()
                                      ipa_qmi_signal_uc_loaded(ipa)
                                        ipa_qmi_ready()
                                          ipa_modem_start(ipa)
                                            register_netdev(netdev)
  ...
kfree(ipa)                          <-- netdev priv->ipa now dangles

ipa_remove() does not call ipa_modem_stop() again before kfree(ipa), so
a subsequent ipa_open() or ipa_start_xmit() on the new rmnet_ipa
interface will hit a use-after-free and the net_device is leaked.
Preventing ipa_modem_start() once teardown begins, or stopping the modem
again after quiescing interrupts and QMI, would close this window.

[Severity: Medium]
Does calling ipa_qmi_signal_uc_loaded() without locking introduce data
races on the QMI handshake state?

Previously, uc_ready, indication_requested, and ipa_server_bye() all ran
on the single-threaded server_handle.wq.  Running
ipa_qmi_signal_uc_loaded() from the IPA IRQ thread without a lock or
barriers allows store-load reordering on ARM64 when modem_ready is
already true:

CPU0 (ipa_isr_thread)               CPU1 (server_handle.wq)
ipa_qmi_signal_uc_loaded()          ipa_server_indication_register()
  uc_ready =3D true                     indication_requested =3D true
  load indication_requested =3D=3D 0      load uc_ready =3D=3D 0
  return                              return  <-- bringup stalls

Because both initial-boot events are one-shot, neither side sends
IPA_QMI_INIT_COMPLETE or calls ipa_modem_start(), leaving rmnet_ipa0
uncreated until a modem reboot.

Racing with ipa_server_bye() during a modem crash can also pass
&ipa_qmi->modem_sq to qmi_send_indication() while ipa_server_bye()
zeroes it with memset(), or leave indication_sent set and initial_boot
cleared for the next boot.  Concurrent ipa_qmi_signal_uc_loaded() and
ipa_server_indication_register() can also send duplicate
IPA_QMI_INIT_COMPLETE indications.

Protecting the handshake flags and copying modem_sq to a local
sockaddr_qrtr under a lock before releasing it to send the indication or
start the modem would avoid these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D10
