Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746156;
	b=QrU64fPwezE3eEFYnq8DqYt/HkIlcmPIHyIrzKmgzIV+w48QiV1Jb5cDEX2thcuZpZv9
	 NqqyrNQYNyed83hKTPX4L+Lj1bwUzW1jekZNJcEwr80TptLN0cypUEpMvhf1Ei5zSA6WS
	 23AIRsGUrGw7lH/I9RGBY+rStvucd8fJrUVQu/KVzaG/M1rv+nKAYZX3kcc2HCv1Pt2Py
	 hPqjOp4BypR9/REml0GRli56QZpZX8WdXOAY8SVrX8tKbuMlXL9kmmFj4hRmzHmGyeBr9
	 8MTde7IQrfIzSsEw3nDSWT2ScFQ8hkXWzN8xZXGeQ6f6YR98EzIxLoJ8ShqkNNPYjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rim2De0XwzZcgtgJx5/72JJ9QwhYWLCAVNSL65uwkyY=;
	b=c7q37N3uliq7s0gChTGPF08XCnziy9LSzEdjXZMrWPCtpQ/xwRT2p/3ixiIGrxsGyUSw
	 ghc9M0hjPMV8+VI/GRSTi3oiy105GsjZStKw1wbL/7Oj7w9xnN/veUdc7056Xy4nqnKGi
	 gVEgkV/EvVUWV0TtSTM4HxUIKhHca9g+2cUkuRydEqCz3DDuMKVHEt288xHDDkeu/tO5P
	 T8pj7+sd/Kqg07PSpvki8I3gbRBXDwT0zkeHf9L1A9Q6LtxOuxszjBDMhUuG+jPbcskDw
	 TLsgCIKh3qkGiSJaxS6ZUympCtorDVzcb3IKHMxy6YActMOVhlRsiPyS3ZDcQTJoQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RQJf/NsN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5591C606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 16:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQJf/NsN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9D21F0092B;
	Tue,  8 Dec 2026 16:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746156;
	bh=Rim2De0XwzZcgtgJx5/72JJ9QwhYWLCAVNSL65uwkyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQJf/NsNcsUYdNOrJesXvAyBuz9e51Z/f/WTIxKPlWVdXG6N4YhGNdAutu1wVDgr1
	 WvLRI8mdad3lZ+s/04tydYlv1buB/WCjNSthdf24xynyNA6q5oP+q60lJW8A/kmPgN
	 wxwFybb03geO7mrOmxjHo7hF6a9X1MOiXYgasWFOZVONI2t1+uD98fUvAqmcXt8ByT
	 brmmIWA83/rUOt7Y3B5IKAbIz8Eq8Al7Npg74YX+xUa7uZ6jEqsE649qdaNGtvmZ38
	 douMyq8PZRvyRtrJIXhxDnsu8rEp8RP07Ic3zDIt4jzZeJQBlA1fMPjG0JtOiDdBQS
	 CsjFVtm0DLXNw==
Message-ID: <sashiko-outbox-256989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/30] dmaengine: pch_dma: convert tasklet to
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <5b54600354d5358cbe3cfbcb0e26737eaab38916.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <5b54600354d5358cbe3cfbcb0e26737eaab38916.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 16:09:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: pch_dma: stale STS0/STS2 clear after remote BH
  scheduling
--

commit c319815aca0280c12e02811944c87ec0b4e359aa
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: pch_dma: convert tasklet to dmaengine BH

This commit replaces the per-channel tasklet in pch_dma with the shared
dmaengine BH workqueue helpers.

> diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
> index 88baf7ffec375..28d5e25d904ba 100644
> --- a/drivers/dma/pch_dma.c
> +++ b/drivers/dma/pch_dma.c

[ ... ]

> @@ -702,7 +702,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
>  				if (sts0 & DMA_STATUS0_ERR(i))
>  					set_bit(0, &pd_chan->err_status);
> =20
> -				tasklet_schedule(&pd_chan->tasklet);
> +				dmaengine_schedule_bh(&pd_chan->chan);
>  				ret0 =3D IRQ_HANDLED;
>  			}
>  		} else {
> @@ -710,7 +710,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
>  				if (sts2 & DMA_STATUS2_ERR(i))
>  					set_bit(0, &pd_chan->err_status);
> =20
> -				tasklet_schedule(&pd_chan->tasklet);
> +				dmaengine_schedule_bh(&pd_chan->chan);
>  				ret2 =3D IRQ_HANDLED;
>  			}
>  		}

[Severity: Medium]
Can calling dmaengine_schedule_bh() before clearing STS0 and STS2 lose a
completion or error interrupt?

Previously, tasklet_schedule() queued the tasklet on the local CPU, so it
could not run until pd_irq() returned after acknowledging STS0 and STS2.
With dmaengine_schedule_bh(), __queue_work() routes chan->bh_work to a
remote CPU when it is already executing there.

pdc_complete_all() starts transfer N+1 via pdc_dostart() before running
client callbacks for transfer N, so transfer N+1 can interrupt CPU0 while
CPU1 is still in pdc_tasklet():

CPU0                              CPU1
----                              ----
                                  pdc_tasklet() (transfer N)
                                    pdc_complete_all()
                                      pdc_dostart() (transfer N+1)
                                      pdc_chain_complete()
pd_irq() (transfer N+1)
  sts0 =3D dma_readl(pd, STS0)
  dmaengine_schedule_bh()
                                  pdc_tasklet() (transfer N+1)
                                    pdc_dostart() (transfer N+2)
                                  (transfer N+2 finishes in hardware)
  dma_writel(pd, STS0, sts0)      <-- clears transfer N+2's status bit

Writing back the stale sts0 or sts2 mask wipes out transfer N+2's newly
raised interrupt bit, stalling the channel and hanging clients waiting for
completion.  Clearing STS0 and STS2 before calling dmaengine_schedule_bh()
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D16
