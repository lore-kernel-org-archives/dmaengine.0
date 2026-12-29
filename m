Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534732;
	b=LVA/EdpUGipkBIW7jMBGbUMB7ZwjhXDE7FgaQjTeIutPEN7mIP7b3E02Eu5z5g8oskcp
	 y9bbFo1YExr6qmf3upE5dNciX3HC3P5ajRADbPHWxKtLLvgabW9L4jj2P9UJxGWkTGK7/
	 tkidevYYXgCaa+jcP4QMoGLUxCpEtEBl4vhLpAgjSDXWlRbREYQOSiNdANqQWJ/D4toho
	 QSqgzSX1OEEPg7W9mOXbOU9V+b1dC/Ziq3Qef2tU/K/ByKGW+t1ie38b3Guakimigpk23
	 eSFa64STB8gLyBP8pTYHD37t/PB/4dosRV4Zunucbm9dkknr4OYlJqx389pP1wY8Ajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9lggtyf5yMtIJqX6F2lZYXPPrA8Hb1sxKqcnH427clU=;
	b=MIjvLwpxqhVdFUDsoYnW3FnPY3s8V0hK3BEKV/4TyBghH4Xrst8o+Rg8inrj+AC8S2eb
	 rEbL4suS38aZW6COtcHFBy/ULaB5s3nwW+8XIiKlDH097LdDGJz74U1Gg+C4ZUvSSaqpo
	 gvPwGFKiP1xfCDQasBUNw9+m6z14EUYYQF9k8oDElq42HcgALkqI7+uCjdrNYh0OOjOSV
	 CqMg3zXPBMNWA66Rms1luh9ollxwXOCecKVBOW9HGeFpS2ahXTlVXJYzSPVEEkYQn2jOS
	 BOuV+l65ME2nIxtvCk2RzPvOZHk2x4wRkjFnh8MvRYTkAkNMWEjmgSgSdOpRQQ/Rhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8xkawhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284E6606A31F;
	Tue, 29 Dec 2026 08:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8xkawhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6031F000E4;
	Tue, 29 Dec 2026 08:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534731;
	bh=9lggtyf5yMtIJqX6F2lZYXPPrA8Hb1sxKqcnH427clU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8xkawhxII34HV8XIN8OM/uLJu24OYEIBMdN6/HLEB+SKCSUtD9SF7+lqc0OrtJ/Y
	 P17ZwrGkZ8VeYS/SKE+eqAh/Hqf8z03+XRLudd24sl4duvla/7wIJYOs1YTFaozS8E
	 FO1E9fcPukZZPxaBhs4wlUxk73xlpBoICKO9wmNmUIV3zmZCfJ2UjOcpcIInG0vIFT
	 8WaK6PAsjYTPQRKnW3GYDd+kPsQcvw506XV/zqnU7ia1n//JJ28sDY4XGzw8X1mVDS
	 SRbtMr9o6oeUKFuKQjR1+c9qE6fp+V59BJgCid6A417eLRg9NSzl8MxtAoUJJv1QRs
	 Y9Qziwwdup3HQ==
Message-ID: <sashiko-outbox-291300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: sun6i: Fix a race on vchan descriptor that
 terminate_all() released
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229084359.18876-1-ginger.jzllee@gmail.com>
References: <20261229084359.18876-1-ginger.jzllee@gmail.com>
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
Date: Tue, 29 Dec 2026 08:58:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: sun6i: unlocked irq_type and pchan->vchan in
  sun6i_dma_interrupt()
- [Low] dmaengine: sun6i: inaccurate Fixes trailer for refactoring
  commit 826b15a7a8ed
--

commit 7fbb61fc7d51d4142a2f8edb6819f74a479cbd2b
Author: Ginger Li <ginger.jzllee@gmail.com>

> dmaengine: sun6i: Fix a race on vchan descriptor that terminate_all() rel=
eased
>
> sun6i_dma_interrupt() reads pchan->vchan without a lock and then uses
> pchan->desc, for cyclic transfers without vc.lock at all and for the
> others without checking it again after taking the lock.
> sun6i_dma_terminate_all() clears both under vc.lock:
>
>   CPU0 sun6i_dma_interrupt()        CPU1 sun6i_dma_terminate_all()
>   vchan =3D pchan->vchan
>                                     spin_lock_irqsave(&vchan->vc.lock)
>                                                                         v=
chan->cyclic =3D false
>                                                                         p=
chan->vchan =3D NULL
>                                     pchan->desc =3D NULL
>                                     spin_unlock_irqrestore()
>   vchan_cyclic_callback(&pchan->desc->vd)   -> NULL pointer dereference
>
> The root cause is that the time-of-check (pchan->vchan) and time-of-use
> (pchan->desc) are not atomic in sun6i_dma_interrupt(). This patches
> fixes this by doing all the checks and uses under vc.lock. The same
> pattern is also observed in sun6i_dma_terminate_all() and
> sun6i_dma_tx_status(), which read vchan->phy before they take vc.lock.
> The patch adopts the same approach to ensure consistency for them.
>
> Found by an experimental static analyzer for concurrency bugs. The patch
> is manually written, with partial textual assistance from Claude. The
> bug was examined through source-code inspection.
>
> Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 =
DMA controller")
> Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
> Fixes: 826b15a7a8ed ("dmaengine: sun6i: Split device_control")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Should Fixes: 826b15a7a8ed ("dmaengine: sun6i: Split device_control") be
dropped?  That commit only moved sun6i_dma_terminate_all() and changed
its parameter type; the unlocked vchan->phy read was already present in
555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA
controller").

> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index 3b849833e08f4..6ea9617710756 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -608,14 +608,17 @@ static irqreturn_t sun6i_dma_interrupt(int irq, voi=
d *dev_id)
>  			pchan =3D sdev->pchans + j;
>  			vchan =3D pchan->vchan;
>  			if (vchan && (status & vchan->irq_type)) {
> -				if (vchan->cyclic) {
> +				spin_lock(&vchan->vc.lock);
> +				/* terminate_all() may have released it */
> +				if (pchan->vchan !=3D vchan || !pchan->desc) {
> +					/* nothing to complete */
> +				} else if (vchan->cyclic) {
>  					vchan_cyclic_callback(&pchan->desc->vd);
>  				} else {
> -					spin_lock(&vchan->vc.lock);
>  					vchan_cookie_complete(&pchan->desc->vd);
>  					pchan->done =3D pchan->desc;
> -					spin_unlock(&vchan->vc.lock);
>  				}
> +				spin_unlock(&vchan->vc.lock);
>  			}
> =20
>  			status =3D status >> DMA_IRQ_CHAN_WIDTH;

[Severity: Medium]
Can sun6i_dma_interrupt() still complete a non-cyclic transfer early
because status & vchan->irq_type is not re-checked under vchan->vc.lock?

sun6i_dma_terminate_all() clears vchan->cyclic but leaves vchan->irq_type
set.  When a vchan is reused for a non-cyclic transfer, sun6i_dma_tasklet()
sets pchan->vchan before sun6i_dma_start_desc() updates vchan->irq_type
under vchan->vc.lock:

CPU0 (sun6i_dma_interrupt)        CPU1 (sun6i_dma_tasklet)
status =3D sun6i_read_irq_stat()
                                  pchan->vchan =3D vchan
vchan =3D pchan->vchan
if (vchan &&
    (status & vchan->irq_type))
  /* sees stale DMA_IRQ_PKG */
                                  spin_lock_irq(&vchan->vc.lock)
                                  sun6i_dma_start_desc(vchan)
                                    pchan->desc =3D new_desc
                                    vchan->irq_type =3D DMA_IRQ_QUEUE
                                  spin_unlock_irq(&vchan->vc.lock)
  spin_lock(&vchan->vc.lock)
  vchan_cookie_complete(...)  <-- completes active transfer early
  spin_unlock(&vchan->vc.lock)

Once vchan_cookie_complete() runs early, the DMA client can unmap or free
its buffers while hardware DMA is still active.

pchan->vchan is also loaded without READ_ONCE() while
sun6i_dma_terminate_all() and sun6i_dma_tasklet() update it concurrently,
so a compiler reload can cause a NULL pointer dereference or a mismatched
spin_unlock() on vchan->vc.lock.

In addition, if pchan is released and reallocated to the same vchan
between reading status and taking vchan->vc.lock, an ABA race lets a
stale status bit complete the newly started descriptor.

Reading pchan->vchan with READ_ONCE() (paired with WRITE_ONCE() on
writers) and re-checking status & vchan->irq_type inside vchan->vc.lock
would close the reload and irq_type races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229084359.1887=
6-1-ginger.jzllee@gmail.com?part=3D1
