Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744686;
	b=PIv5PtvZMX0+C8IboF1O2mva+9rqWDs0LJ5uURPmP0rv0Vcgi8fJZbkQ/Jp5k+YyTMY7
	 AYC+ah8QqQfqeok8Iv7JYxc5ldjsniFXBFshaL+HwORZkzTt65+jUt4IPiOEE6jrOzK4T
	 FO1XOQKo/lRO7SCfcLrvBUj87pVc8XlS4KdaMvT3gI1+FZmXBkEqiToKsYbj62pZ1ADwd
	 4uKRHMhsQr56S9HI9iV7sFYYZqfCwuT49Ppz5Qip0LZpqKxvjygSmGzqAZ7kYwWTtpQj6
	 C5BMWpVSB+tzNEONlD0b1xiRfk1ob/wqxNBC4W2n4bK9zkeavwjeTjYYCjLVzsERAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E7te3mHHpGo12lDeqg2ko578zfH5mdepXO8sS7sdRjQ=;
	b=GTuiKuwCFa7+wyH/j/yZccZ7kE+FwW+8TGHLGN/sb95xUjSUI0SYstYa0zFUKAsdiqP3
	 wnfcOCdhYr1Y5P1rOgkGvsfOj+zeyXbDcvm9vo3qhojMHvFis4SzLqWAo67/vbDvZBD7O
	 2zFYIs3DeoNgPHKshnOp+Pj9iPKpr5/laM8YIFegC5GHS0NbFdHoLOG1oAXIGHAc+EDbr
	 nnQcymN5MS69f58wZLzG5dZTYrsChxLHk8yGYLf2Ir9uIm2zy/x99UFm2+y2sgfoDL2Cm
	 +lSI+qSE9CkuAONMcANRElIu1pPIyJU5A/grB7m1GnCyCYQxlGScg6rpb+AZEJ71jWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaHOznid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE1E606A330;
	Tue,  8 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaHOznid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857AC1F0092B;
	Tue,  8 Dec 2026 15:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744685;
	bh=E7te3mHHpGo12lDeqg2ko578zfH5mdepXO8sS7sdRjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OaHOznidabr66GUUqivVavokCRWwAzMSsgGrG+0i4e7xiPIio+pQHwsD31BrXFm7O
	 77iJCzHUKe+6hSLm5DS/dvRkfQmG7Pdm2NwrFvc5I8uozCJnrujGSBsh3nRPEZmU8y
	 nsPEXaxrYh2ddFltbMfpITyjRhKoRO1DvJMnwqI30Y6NweluudcgbYAcpZoGrg5A48
	 qe16fx/dzAZuaUTSF95nEtcXk1mrhpSxyZBNrZqQNtHyBG2iFCWJIpBU38+sT7lAeB
	 1oibmv/Y0LUeqn3W5SOEJw7HYiKHMkzXepTcB9bXLD1i2tf7ZyDnMFt+Csl6LrCqEC
	 1g7HcqKxzwXlQ==
Message-ID: <sashiko-outbox-256935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/30] dmaengine: add tasklet-backed channel BH
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-amlogic@lists.infradead.org, imx@lists.linux.dev, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 15:44:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: ti: k3-udma: udma_probe() mutates internal
  dma_chan.bh_work_fn
- [Low] dmaengine: undocumented locking and lifecycle contracts on new
  BH helpers
--

commit e5b9e7d1b8cf4cefab25e28e17fc9f9729a0bdbb
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: add tasklet-backed channel BH helpers

This commit adds tasklet-backed bottom-half helpers (dmaengine_init_bh(),
dmaengine_schedule_bh(), and dmaengine_kill_bh()) to struct dma_chan,
converts virt-dma to use them, and updates drivers that directly killed or
overrode the virt-dma tasklet.

[ ... ]

> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 7eb8d53b48638..cbc1c9192e282 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1466,6 +1466,48 @@ static void dmaengine_destroy_unmap_pool(void)
>  	}
>  }
> =20
> +static void dma_chan_bh_entry(struct tasklet_struct *tasklet)
> +{
> +	struct dma_chan *chan =3D from_tasklet(chan, tasklet, bh_tasklet);
> +	dmaengine_bh_work_fn fn =3D READ_ONCE(chan->bh_work_fn);
> +
> +	if (fn)
> +		fn(chan);
> +}
> +
> +void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
> +{
> +	if (WARN_ON(!fn))
> +		return;
> +
> +	if (WARN_ON(chan->bh_work_initialized))
> +		return;
> +
> +	chan->bh_work_fn =3D fn;
> +	tasklet_setup(&chan->bh_tasklet, dma_chan_bh_entry);
> +	chan->bh_work_initialized =3D true;
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_init_bh);
> +
> +bool dmaengine_schedule_bh(struct dma_chan *chan)
> +{
> +	if (WARN_ON(!chan->bh_work_initialized))
> +		return false;
> +
> +	tasklet_schedule(&chan->bh_tasklet);
> +	return true;
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
> +
> +void dmaengine_kill_bh(struct dma_chan *chan)
> +{
> +	if (!chan->bh_work_initialized)
> +		return;
> +
> +	tasklet_kill(&chan->bh_tasklet);
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_kill_bh);

[Severity: Low]
Should dmaengine_init_bh(), dmaengine_schedule_bh(), and dmaengine_kill_bh()
have kernel-doc comments documenting their calling context and lifecycle
contracts?

dmaengine_init_bh() expects a zero-initialized channel, allows only a single
initialization, runs fn in non-sleeping BH context, and must be paired with
dmaengine_kill_bh() before freeing the channel.

dmaengine_schedule_bh() is safe from hardirq or atomic context with spinloc=
ks
held, and its boolean return value semantics are undocumented.

dmaengine_kill_bh() may sleep (so it cannot run in atomic context or from
inside the BH callback), is a no-op if uninitialized, and leaves the channel
BH reusable afterward.

[ ... ]

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 78a67cb9d6e00..14cf34dbe279c 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c

[ ... ]

> @@ -5627,8 +5627,8 @@ static int udma_probe(struct platform_device *pdev)
>  		if (!uc->name)
>  			return -ENOMEM;
>  		vchan_init(&uc->vc, &ud->ddev);
> -		/* Use custom vchan completion handling */
> -		tasklet_setup(&uc->vc.task, udma_vchan_complete);
> +		/* Override the default vchan completion handler */
> +		uc->vc.chan.bh_work_fn =3D udma_vchan_complete;
>  		init_completion(&uc->teardown_completed);
>  		INIT_DELAYED_WORK(&uc->tx_drain.work, udma_check_tx_completion);
>  	}

[Severity: Low]
Should udma_probe() avoid writing chan->bh_work_fn directly?

Direct assignment reaches into an internal struct dma_chan field, bypasses
the WARN_ON(!fn) check in dmaengine_init_bh(), and omits WRITE_ONCE()
matching READ_ONCE(chan->bh_work_fn) in dma_chan_bh_entry().

Providing a dmaengine helper to override the callback, or a vchan_init()
variant that accepts a custom handler, would keep the BH fields encapsulate=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D1
