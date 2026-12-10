Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934132;
	b=Tfcd7el2gns2hHU5DTJXWeAMJ+Yp3WHxqWpS1vJGBjxuomsePO2jC1qSY7r1tMZngIqa
	 JHQIFDD2DzwpQdDxH8MV7AcK3GTUtso8AD93hrReL/6bwe611pKqDIA+NOlUAA6lwwVDy
	 srf1D3BU+BI4JrcRNS8pgnUtBomVI0rEBXCtRQGxYNPdiTchTUDZYT7AhNDQhVlfFo0GS
	 a0BqztVn7PUhhb00EPJQvfsvFY2hCCu2oh6wYRzDWhMmNxf+PmSpmFXPbWhXkc/LhQVRY
	 CHWecBpkTIq9QhF9NslciRSaBbW7rQAgRzvheF7nKFVCI15gIug44WxeRp6DT5xPdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cICuqQbDqSVjbTQklhbHsKPRat/toZdwDiJm5uPvQQ4=;
	b=L6J79u4kWw5YKPzSRE2yH23mvNlA8aMhFLHnQnnqw2JupTKcEeoVUizYt3/rwbYy2TG0
	 rcgBhncF3wX/22PnrFCDjJaz+OG02w5vnbVVLNjOqM0w6Ex7vy1JL1ZW/+oBo6VVg7LvP
	 +9RA5X9WTPrSZtMin60LTLg239na8guoNnqCEkNZl/SWreibg//yqMECHBQP4E3se8qDD
	 /RSO4ELp0EN0BAKNeeGJd16Drq8AiPJgqfO9Z/FfGpH1b8s/+MDDNUR70E/51l5vw771e
	 rcmQR6hMeFIeWPGcXmyd+p/cfjSlqMQrOnTewI+mJ7prb8w09lqZRYrdzWN+VntcW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxh+HkO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B77606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxh+HkO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7278A1F0092B;
	Thu, 10 Dec 2026 20:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934131;
	bh=cICuqQbDqSVjbTQklhbHsKPRat/toZdwDiJm5uPvQQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bxh+HkO8J+6gSYjWaDppzIDcWdYawX22GbxDLItrXILTaWbje8wIq5yRLfovOgHtP
	 6sC6D25+N2/SOhaiDd7hSjeLxIgzI4N3e/Q8wQcm2o2lPcP9vkP8iKFLTnzWPKFl1Y
	 9i29T+lMJw6XQYJKJ67O+hX/vZ8AopPTk0gTk1Tz5a0WIvmKyo+7IvBXTK9NRKJvCV
	 kfPwloMKo5qpoz40I13/5nxhxBmcheWd0H6cC/HqbSvWp4aR2kgfMwRomSSjehAQBX
	 2uvr7WZjGUbGIK9f9P8smlH/9vtSBCqaYSkvGSRgJJbKdUmrg8FQNL9/EMg1drbvC8
	 m7Gru0KZydEeQ==
Message-ID: <sashiko-outbox-262005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 01/11] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210200719.3541000-2-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-2-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:22:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: pl08x: pl08x_probe() registers OF DMA when platform
  data is set
--

commit 4c3e6f6052f92575a74b9e27375c7ddc578015c6
Author: Lee Jones <lee@kernel.org>

dmaengine: pl08x: Defer OF DMA controller registration until slave setup

This commit splits of_dma_controller_register() out of pl08x_of_probe()
into pl08x_of_register() and calls it in pl08x_probe() after registering
the slave DMA device, unwinding slave registration on failure.

> diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
> index e2bc7d5b2f314..060b457366cc4 100644
> --- a/drivers/dma/amba-pl08x.c
> +++ b/drivers/dma/amba-pl08x.c

[ ... ]

> @@ -2942,6 +2954,15 @@ static int pl08x_probe(struct amba_device *adev, c=
onst struct amba_id *id)
>  			__func__, ret);
>  			goto out_no_slave_reg;
>  		}
> +		if (np) {
> +			ret =3D pl08x_of_register(adev, pl08x);
> +			if (ret) {
> +				dev_warn(&pl08x->adev->dev,
> +					 "%s failed to register OF DMA controller - %d\n",
> +					 __func__, ret);
> +				goto out_no_of_dma;
> +			}
> +		}
>  	}

[Severity: Low]
Should pl08x_of_register() still be skipped when platform data is supplied?

Previously, of_dma_controller_register() ran inside pl08x_of_probe(), which
is only called when dev_get_platdata(&adev->dev) is NULL.  On DT platforms
supplying static platform data via OF_DEV_AUXDATA (such as SPEAr300 in
arch/arm/mach-spear/spear300.c), both np and platform data are non-NULL.

With this change, pl08x_probe() unconditionally registers an unwanted
of_dma entry on of_dma_list and wires up pl08x_of_xlate(), which assumes
DT-probed channels and mutates plchan->cd->periph_buses in place against
static muxed tables.

Gating pl08x_of_register() on !dev_get_platdata(&adev->dev), or tracking
whether pl08x_of_probe() ran, would preserve the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200719.3541=
000-1-lee@kernel.org?part=3D1
