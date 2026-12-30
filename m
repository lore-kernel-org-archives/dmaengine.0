Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607145;
	b=sCwKPPGoWU2M8oB5s1Wum92QOfhBP4RULue9T5qsZfj0lLzbzKiXXzm3npD792zOLc6C
	 EMX4BbZoAzOeohcTd/thtn30cUbd3KQa33jsNMjaDpIIifE0VG31MGQslUCXoAzMGCekd
	 XgppxDVZyJywCdvBOp8YO3bsD6Q/Lpd1+S5EzlD7ksUkRgVDPToxZqwrntw2deONHgeey
	 JkawHzqAeiDHEsmsS4SywQQuqq7b5HzInxFs4Uz7tSXgokr2HnHqaaM3D8BbkDe+kaenQ
	 bLcUYagrA4eZYyZpJ4Pzt62rrxXx7qdOPTzGmbYgx3B8w2OBR9Ain+v20aW5sD9WYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JmjOqPgeFKK+rgJWRgctmoQVyVGr+9b5QYUWwGejoJ8=;
	b=CohplX1uiIGYeNYeixwlB9vkR2FTIeArKRmoET9xYULYnLXtNujPmwz539375OvWMJ8i
	 golMh+ZkSfCSUtGeFAdTa0taKq1iI5zaKsPMHNaPk21qB0RBxC/AdhUUW3bCc0pAVUJz6
	 qqAmfZpPWjJMClC19Wc/cZm7MNtuH+EPvIvUOU7ouwfnu7q2XXl/MZA2bRbMU1jddyUCG
	 Rak7eUQyta7o0e1Cwt4s6vl0BsCT60wshAlNDiVzpLb79H3eaoU+4O2qe7phHTfb5/QvH
	 f76cYQKtTWZ3zf6Wi2VMuFYExHpnRtZ2C9yKR5v0invnLU5eQ/wnCt8CTB0/tl5Sehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGTV1+CN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133FD606A31F
	for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 05:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGTV1+CN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7072C1F000DA;
	Wed, 30 Dec 2026 05:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798607144;
	bh=JmjOqPgeFKK+rgJWRgctmoQVyVGr+9b5QYUWwGejoJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TGTV1+CNDvdzb1d4XqhfxnBnLa+Sj/HE/1AG3jsCY9enx3TRo1QcM3tmfleDyb4uw
	 1LGyXlfajs0+cY4fcsmZwor2g98r8hWJB+26/pfmK46RKII09dM+D121qNRnk5QsUe
	 s13XkwQm1uKUS5k6wzIkTuQ1+SbfyPWe8hVI43V5BEtbQ16kVo1RKzvxhQnubXHVXf
	 fMehJWjpIA/gRf7y/HCBdowT1ng9/gCU+RTK9dNrYd7LAjC9V6H0Rpyr6AylE5+yub
	 x9aNP76Qejqw8fHRrSupJ/gRvXqPzpX8fg9Q5L1Zv3Z4Gygt2YChEtuQPCMWT2EQjp
	 n66A8AxJ6qW1w==
Message-ID: <sashiko-outbox-292307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: arm-dma350: Look up the descriptor under
 vc.lock in d350_irq
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261230045548.449338-1-ginger.jzllee@gmail.com>
References: <20261230045548.449338-1-ginger.jzllee@gmail.com>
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
Date: Wed, 30 Dec 2026 05:05:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: arm-dma350: unlocked CH_STATUS read in d350_irq()
  races terminate
--

commit 91a558b479d298967b84984246dd0b2ad8b3f5cb
Author: Ginger Li <ginger.jzllee@gmail.com>

dmaengine: arm-dma350: Look up the descriptor under vc.lock in d350_irq

This commit moves the dch->desc lookup in d350_irq() under dch->vc.lock
and returns early after clearing CH_STATUS if dch->desc is NULL.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 9bef78c2df811..39e277a3a0633 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -470,13 +470,21 @@ static irqreturn_t d350_irq(int irq, void *data)
>  {
>  	struct d350_chan *dch =3D data;
>  	struct device *dev =3D dch->vc.chan.device->dev;
> -	struct virt_dma_desc *vd =3D &dch->desc->vd;
> +	struct virt_dma_desc *vd;
>  	u32 ch_status;
> =20
>  	ch_status =3D readl(dch->base + CH_STATUS);
>  	if (!ch_status)
>  		return IRQ_NONE;
> =20
> +	spin_lock(&dch->vc.lock);
> +	if (!dch->desc) {	/* d350_terminate_all() was faster */
> +		writel_relaxed(ch_status, dch->base + CH_STATUS);
> +		spin_unlock(&dch->vc.lock);
> +		return IRQ_HANDLED;
> +	}
> +
> +	vd =3D &dch->desc->vd;

[Severity: High]
Can reading CH_STATUS outside dch->vc.lock apply a stale interrupt status
from a terminated transfer to a newly started descriptor?

CPU0                              CPU1
d350_irq()
  ch_status =3D readl(CH_STATUS)
                                  d350_terminate_all()
                                    spin_lock_irqsave(&dch->vc.lock)
                                    writel_relaxed(CH_CMD_STOP, ...)
                                    dch->desc =3D NULL
                                    spin_unlock_irqrestore(&dch->vc.lock)
                                  d350_issue_pending() -> d350_start_next()
                                    spin_lock_irqsave(&dch->vc.lock)
                                    dch->desc =3D desc_B
                                    writel_relaxed(CH_CMD_ENABLE, ...)
                                    spin_unlock_irqrestore(&dch->vc.lock)
  spin_lock(&dch->vc.lock)
  vd =3D &dch->desc->vd             <-- points to desc_B, not desc_A
  vchan_cookie_complete(vd)       <-- completes live transfer B early

Even dmaengine_terminate_sync() does not prevent this because
d350_synchronize() only calls vchan_synchronize() and does not call
synchronize_irq(dch->irq).  Because dch->desc is non-NULL again when CPU0
acquires the lock, the new !dch->desc check is bypassed.

Completing transfer B early allows the caller to unmap and free DMA
buffers while hardware is still transferring, and if CH_STAT_INTR_DONE was
set, d350_start_next() reprograms the active channel mid-transfer.

Moving the CH_STATUS read inside dch->vc.lock, waiting for stop and
clearing latched CH_STATUS in d350_terminate_all(), and calling
synchronize_irq(dch->irq) in d350_synchronize() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230045548.4493=
38-1-ginger.jzllee@gmail.com?part=3D1
