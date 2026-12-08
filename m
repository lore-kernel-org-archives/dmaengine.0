Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747764;
	b=HsAcSSO3tGdnLPs/yuyat5r6My/jeZssIfHiCFmGVpBvAcWoBeJF+2fMtMHHP/qXuAXi
	 J4BYYQsltuEeT48aWy4+esLhofCkil2qZyKrXEjK2lnFmYgwsnDv8rrxs583kkN9cInrr
	 dzZ/1fiPuLYY8K7mMa0RfQuYDq5BUo6uxQBfHB1Vbtg/LC2u1rZ4SuS3FbbS5xIQYtys5
	 BZ2TsqjBly3ZYzNSOlfacetYvgrJ3YQK6z5IlpDwngcf9J5FZh8X0u1elkl+H5HsqoliS
	 t4Bt29RhECJs5TE+ZHH2c5OvuaE4Wdi7YOnP0LWS18iaHoZb0varYZkSNo1RkAq4UNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d+UfuEEwZAkQHkDAwmEM+VIATtHqAsV4S9v7SoTtxRY=;
	b=u8fbTQlRs1cmSQgHb77zNqJDl8/wPVr+MAh1zzf7CvPh2SYdYfdTml82UQrpsBUL/yYN
	 zQitKUGVeM2rCnr8LnQ0XIhwCf3RMF1F5bT5VF+7VZawXk3/Vy+/FYqftJFSH95hJyHPl
	 UJJV33/e0fFen9G0jdQwfDTYRYtNj8f8hVLgbJ0BNAdzOZvfXf8pv3pgLi2oq5qKi3dpQ
	 +8NFelQfGKENloam+Y8jrf+y6GtzrhI8TG+C8JFV9QKKpyWx4QlBE3FeSwZEVfvA9RoZg
	 PSPo28PNSVWss/hWX2Kigl+RIN1hUexBhdZ0wIKYzkxu3vBJlyLTk8g6zUY9TZ5+SMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE42NGLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9B4606A33F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 16:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE42NGLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A7D1F00936;
	Tue,  8 Dec 2026 16:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747764;
	bh=d+UfuEEwZAkQHkDAwmEM+VIATtHqAsV4S9v7SoTtxRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kE42NGLmNGHHG+uf7zLqdOXIlpz/tp6Vzyje9TLkHVjhDZZFJOaokWh4n6FL2Q59d
	 oNS8i890J7YjLwaPIkL95LazF8P2HdSRPw40LUqlFsHVs95K7X6QWVAGwBFslVXDfg
	 7GIRYpf80dcq21avZx/4rQXvC7tH+HNk8sbi9fhSaXxb0IpqeH6hei9+66pghUzl+S
	 NxtJIhIzq++D4fgbonLIPGsdHCB27rOsR4APsPoQtQMFQa5Oiu+8UZviJNc5tUvdA2
	 eSh2PrlAZiCWaUhLiER7NLLIIRAQE/GspXSZ6rQIqsYQO3slKd3Y25ObKSG4k1dbwp
	 yFu1kGTLaF8tA==
Message-ID: <sashiko-outbox-257044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 29/30] dmaengine: qcom-gpi: defer callbacks via vchan
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 16:36:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: qcom-gpi: HI_SOFTIRQ demotion and double BH
  dispatch via vchan
- [Low] dmaengine: qcom-gpi: misplaced comment above gpi_synchronize()
--

commit eff42ded2b352da71fc2210d01c465eec809d4ea
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: qcom-gpi: defer callbacks via vchan

This commit converts qcom-gpi to complete descriptors through virt-dma
rather than invoking callbacks directly during event processing, and adds
vchan synchronization in gpi_free_chan_resources() and a
device_synchronize() callback.

> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 665d8a0bbaf89..196c1971e5634 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -981,8 +981,12 @@ static void gpi_process_imed_data_event(struct gchan=
 *gchan,
>  		result.result =3D DMA_TRANS_NOERROR;
>  	result.residue =3D gpi_desc->len - imed_event->length;
> =20
> -	dma_cookie_complete(&vd->tx);
> -	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
> +	spin_lock_irqsave(&gchan->vc.lock, flags);
> +	list_del(&vd->node);
> +	vd->tx_result =3D result;
> +	vchan_cookie_complete(vd);
> +	spin_unlock_irqrestore(&gchan->vc.lock, flags);
> +	return;
> =20
>  gpi_free_desc:
>  	spin_lock_irqsave(&gchan->vc.lock, flags);
> @@ -1067,8 +1071,12 @@ static void gpi_process_xfer_compl_event(struct gc=
han *gchan,
>  	result.residue =3D gpi_desc->len - compl_event->length;
>  	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
> =20
> -	dma_cookie_complete(&vd->tx);
> -	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
> +	spin_lock_irqsave(&gchan->vc.lock, flags);
> +	list_del(&vd->node);
> +	vd->tx_result =3D result;
> +	vchan_cookie_complete(vd);
> +	spin_unlock_irqrestore(&gchan->vc.lock, flags);
> +	return;
> =20
>  gpi_free_desc:
>  	spin_lock_irqsave(&gchan->vc.lock, flags);

[Severity: Medium]
Does calling vchan_cookie_complete() here demote GPI completion callbacks
from HI_SOFTIRQ to TASKLET_SOFTIRQ and add a second bottom-half dispatch on
every transfer?

gpi_process_ieob() still runs gpii->ev_task via tasklet_hi_schedule(), while
vchan_cookie_complete() uses dmaengine_schedule_bh() on the non-WQ_HIGHPRI
dmaengine_bh_wq.  Earlier commit "dmaengine: add high-priority channel BH
scheduling" added dmaengine_schedule_bh_hi() to avoid this demotion.

Keeping gpii->ev_task in HI_SOFTIRQ while deferring completions to
TASKLET_SOFTIRQ also adds a second softirq dispatch, a WQ_BH hop, and a
third vc.lock acquisition in vchan_complete().  SPI RX descriptors in
setup_gsi_xfer() have no callback yet still schedule a BH run to free them.

Synchronous clients such as geni_i2c_gpi_xfer() and setup_gsi_xfer() wait on
each completion and cannot coalesce across descriptors, so every I2C or SPI
transaction pays this priority demotion and double-dispatch latency.

> @@ -1992,6 +2000,13 @@ static int gpi_ch_init(struct gchan *gchan)
>  }
> =20
>  /* release all channel resources */
> +static void gpi_synchronize(struct dma_chan *chan)
> +{
> +	struct gchan *gchan =3D to_gchan(chan);
> +
> +	vchan_synchronize(&gchan->vc);
> +}
> +
>  static void gpi_free_chan_resources(struct dma_chan *chan)
>  {
>  	struct gchan *gchan =3D to_gchan(chan);

[Severity: Low]
The "release all channel resources" comment now sits above gpi_synchronize()
instead of gpi_free_chan_resources(), even though gpi_synchronize() only
drains deferred completions.  Should gpi_synchronize() go above the comment?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D29
