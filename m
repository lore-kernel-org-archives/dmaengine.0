Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947067;
	b=AyOibr1QFVltaaKagZSWYTr2pz5xm3URiL1uGh7uBhNS2TwnGh/mE+tS+KRq18UUz3lJ
	 PRIVuyDZk+Fjb3LsjjUlwN2pmqH01S1Mp9I4Qq9iZzaUlQHvs6vId2mmLxZl6j5KTS4Hh
	 1qXSssO/ZQPMJ7Ho7pE2Z4ceV7PBYFgZ6zUrun6yG9kkFlaa2NR5kWpEeGC/N650HOU5H
	 4oxzVYk+6wQZTQEI+wvevXiyIAtiAoEVoaRGj4GNVDN9h8M6Ez9/xFv+kltM6FHsa6swC
	 tgkR9y7sm7X0JtEgsp5gq29nAY/VM3CGTqLP/oo9lXqKC5T795yjlWECQ1E6LV3PY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCvV+vO7rCf6V2nOQZDV/99ikGXbMhIC9406m7U8kpg=;
	b=ECFw9WgjsER6MKFgXuSYeLc3uDFOfOX05ccSUHu5vGfiXfRcij+HHIbsik92R0FDK54v
	 /BMGpj5fVKeaJlMQFkdhFAvWfr9NSLrBlKFM5I8kHyB+qBPcSZs7YSv/u+Pu4JrPEtaB9
	 W++XCb2KCYubO8xBcxmEtIfjkcktsLVuZuQ+zWkxfNMCD9esSDUJvaUvINSiBZHjAaIue
	 PkWX6EDCb+YOaNjjlTXFYEwaddWhAbkxiTS9ZwExg0Kg+l8rmcWNpn1S5Z4F/3Hv8cYNf
	 Q6BEK3qtI/coOk+FeghLcllIy/DBzL/SgcM1v2BfhiTcfuP+S3L7mYgYYKKimaIbVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odActFsL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B29606A31A
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odActFsL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB43B1F000D9;
	Tue, 22 Dec 2026 13:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947067;
	bh=WCvV+vO7rCf6V2nOQZDV/99ikGXbMhIC9406m7U8kpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odActFsLOxJ0uAH2EjyeG+0ES1+M16UHYQfYSP2v/xwd7ds5Xkv50CZE+EvwSWcxh
	 Hb+5zeO2JQx+TMFqXwdes0SXU1CdrD8zhlaG6tL+mwmK36WGqwOSf32MzTivBMybR1
	 lowS35Q0xijM2kHO3MUyybSCMwWYYi4AzPDEQO5Jk1J27zCEbNWrn6y1mUmI5pvfhD
	 OxoDE/N7ICIjU8zmikEFL11pcM/mxKrXYG+5WBbnz6JkuDdGuQ/QxfTuLm2EEEODWb
	 NZ6iOY+wkvgQEbYCVLW2XTt9eZET4JYCEdNZe3AaUASbivoXfVbGzJnnH7FD/t3CtW
	 YbA3pJctt3myw==
Message-ID: <sashiko-outbox-284421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] dmaengine: switchtec_dma: check ioremap() return
 value
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261222133447.3504-1-davemadmaxxx@gmail.com>
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
 <20261222133447.3504-1-davemadmaxxx@gmail.com>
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
Date: Tue, 22 Dec 2026 13:44:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: switchtec_dma: unnecessary err_enxio goto-to-goto
  refactoring
- [Low] dmaengine: switchtec_dma: inaccurate Fixes tag for unchecked
  ioremap()
--

commit bd225d9eebb167e90768d3ead7203527784198e6
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> dmaengine: switchtec_dma: check ioremap() return value
>
> ioremap() can fail and return NULL. Accessing the device registers
> without checking its return value may cause a kernel fault.
>
> Return -ENOMEM on mapping failure and reuse the existing memory
> cleanup path without attempting to unmap an invalid address.
> Consolidate the -ENXIO error handling.
>
> Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware initia=
lization and cleanup")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
Should the Fixes tag point to d9587042b50f ("dmaengine: switchtec-dma:
Introduce Switchtec DMA engine skeleton") instead?

That commit introduced both the unchecked ioremap() call and the
unconditional iounmap(swdma_dev->bar) in switchtec_dma_create(), while
30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware initialization
and cleanup") only added the subsequent register reads.

> diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
> index 1af938bb40b3c..a137492a8bdd1 100644
> --- a/drivers/dma/switchtec_dma.c
> +++ b/drivers/dma/switchtec_dma.c

[ ... ]

> @@ -1283,16 +1287,14 @@ static int switchtec_dma_create(struct pci_dev *p=
dev)
>  	chan_cnt =3D readl(swdma_dev->bar + SWITCHTEC_REG_CHAN_CNT);
>  	if (!chan_cnt) {
>  		pci_err(pdev, "No channel configured.\n");
> -		rc =3D -ENXIO;
> -		goto err_exit;
> +		goto err_enxio;
>  	}
> =20
>  	chan_cnt =3D switchtec_dma_chans_enumerate(swdma_dev, pdev, chan_cnt);
>  	if (chan_cnt < 0) {
>  		pci_err(pdev, "Failed to enumerate dma channels: %d\n",
>  			chan_cnt);
> -		rc =3D -ENXIO;
> -		goto err_exit;
> +		goto err_enxio;
>  	}
> =20
>  	swdma_dev->chan_cnt =3D chan_cnt;
> @@ -1329,6 +1331,10 @@ static int switchtec_dma_create(struct pci_dev *pd=
ev)
> =20
>  	return 0;
> =20
> +err_enxio:
> +	rc =3D -ENXIO;
> +	goto err_exit;
> +
>  err_chans_release_exit:
>  	switchtec_dma_chans_disable(pdev, swdma_dev);
>  	switchtec_dma_chans_release(pdev, swdma_dev);

[Severity: Low]
Is the err_enxio label refactoring needed in this fix?

This changes two unrelated -ENXIO error paths to jump through a new label
that sets rc =3D -ENXIO and immediately jumps over err_chans_release_exit to
err_exit.  That adds more lines than it removes, breaks the linear error
unwinding, and widens the diff for a Fixes-tagged bug fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222133447.3504=
-1-davemadmaxxx@gmail.com?part=3D1
