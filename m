Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747260;
	b=o/9l+XzoBgU1edt31MXCPIw8cNNKrmtU6PZQbYadjAdwsbE7esYpaMphXIJLGxTnUx+/
	 GPnOw6Ns+w3mRenZrPshoDOHlrAxSjZQ5mu0p75aHb8fLsqvdS9toGSVbcpf2x7uLNhRW
	 8cM6gsPZO394xGCk8gf6usvxPHauwv2gsUieQITMmQ3VVYLUAtbArwbIti6cuiQaQSv6M
	 MYXKaQL1zJNK87Da7pFf5VWy3KZoyfuiNn8+k1xwowhmjZ+cZIavqiI0y4z+Ri/Yy6r1C
	 wxAulwsNjH0sMeqSrjp2zr//T8w3xu9Bi84bMsqGOiChbfGAfYyC89wdI2VYSuE4seQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=21q2bePeaz5Vy7x0Cdqafj6cU2qXouVdD3+ubO40gJU=;
	b=sBWfdOgcsJtU8GjxNfbHqs5PA/NpiEvw3SGIa9QrkzPRNOEQRwkz3KjE9MVEOzxogLCX
	 bPPs05iYTcEsYgrnEc+zq9sBbRy3OTTYb+SSNHidY/0Yqy69uP2ap/dOrrowZjtt0jU/3
	 MCTOCPsFrZM0zUkq5YP8k1QA3sFnmYQSrhV57lTJFKZf/NpBBukYMASnaFMt2qq6j0PqB
	 QfDcc4fV3Trl8tzMuvtzafuwQT7i83kd6Tns/bwZwVio4zPzdhzGyE1si6ynvi4LqOtfG
	 UwgSV9wVaf31esgQnj9Umz93K5Xuyr9EWSAXU11zUDER2Jket9Ny+3ykN/eKlKCqAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpvQv40V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B645B606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 16:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpvQv40V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3365C1F0092B;
	Tue,  8 Dec 2026 16:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747260;
	bh=21q2bePeaz5Vy7x0Cdqafj6cU2qXouVdD3+ubO40gJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpvQv40VZKvWB3/8hROMZxaa3m3VKfXMVOQsd8CEzQ95Rvz0PSXXyGFOPSzgOmaMp
	 1ItHKO5P7RhrFv2U1PY24zbmNKBki6uPiBSrMp7r/pTwmwPPDHHw/fJWm5LaV7LbbI
	 Wyxd3wHB3TIsgJxD+gwwO7zuMaMMyix8EHP6Ydo7KyxPgXle74gqPPDtvjkxR9pEdL
	 VeUHNA2Xpg8XyLOy978rIAlcnggQHqYvmq2dXVXn/Ot+GkM11XmJCqO+Xxu9U+5KxR
	 1J08Kj63cuAdyXL79D7bj2Mj3VReSOhiOYBeJjKQkv3CqQnJq6VDpEcCbBKCZwqbqc
	 r/Tr5C8ShN55w==
Message-ID: <sashiko-outbox-257023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 16:27:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dmaengine: tegra20-apb: dmaengine_kill_bh() loses
  concurrent-caller sync
- [Low] dmaengine: tegra20-apb: tegra_dma_tasklet() open-codes
  to_tegra_dma_chan()
--

commit 6a123e5c2cfd96065da8820341e7d31d34985089
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: tegra20-apb: use channel BH helpers

This commit replaces the per-channel tasklet in the Tegra20 APB DMA driver
with the shared dmaengine_*_bh() channel bottom-half helpers.

> diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
> index 7ff8c0241f61f..2eca4a2567cb2 100644
> --- a/drivers/dma/tegra20-apb-dma.c
> +++ b/drivers/dma/tegra20-apb-dma.c

[ ... ]

> @@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct t=
egra_dma_channel *tdc,
>  	}
>  }
> =20
> -static void tegra_dma_tasklet(struct tasklet_struct *t)
> +static void tegra_dma_tasklet(struct dma_chan *chan)
>  {
> -	struct tegra_dma_channel *tdc =3D from_tasklet(tdc, t, tasklet);
> +	struct tegra_dma_channel *tdc =3D container_of(chan, struct tegra_dma_c=
hannel,
> +						     dma_chan);

[Severity: Low]
Can this use the existing to_tegra_dma_chan(chan) helper instead of
open-coding container_of()?  All other functions in this file use
to_tegra_dma_chan().

[ ... ]

> @@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
>  	 */
>  	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
> =20
> -	tasklet_kill(&tdc->tasklet);
> +	dmaengine_kill_bh(&tdc->dma_chan);
> =20
>  	pm_runtime_put(tdc->tdma->dev);
>  }

[Severity: High]
Can dmaengine_kill_bh() return while tegra_dma_tasklet() is still running
on another CPU?

Unlike tasklet_kill(), dmaengine_kill_bh() cancels a pending work item and
runs it inline outside any workqueue worker:

drivers/dma/dmaengine.c:dmaengine_kill_bh() {
	if (disable_work_sync(&chan->bh_work)) {
		local_bh_disable();
		dma_chan_bh_run(chan);
		local_bh_enable();
	}
	enable_work(&chan->bh_work);
}

With no per-channel serialization, a concurrent dmaengine_kill_bh() call
sees no pending or worker-executed work in disable_work_sync() and returns
immediately while the first caller is still executing the callback:

CPU0                                CPU1
tegra_dma_synchronize()
  dmaengine_kill_bh(&tdc->dma_chan)
    disable_work_sync() -> true
    dma_chan_bh_run()
      tegra_dma_tasklet()
        dmaengine_pcm_dma_complete()
                                    tegra_dma_synchronize()
                                      dmaengine_kill_bh(&tdc->dma_chan)
                                        disable_work_sync() -> false
                                        enable_work()
                                    <-- returns while callback runs
                                    snd_pcm_lib_free_pages()

Two threads sharing an ALSA PCM fd can hit this via concurrent
SNDRV_PCM_IOCTL_DROP calls, since snd_pcm_drop() -> snd_pcm_sync_stop()
calls tegra_dma_synchronize() without pcm_stream_lock or buffer_mutex.

CPU1 can then run SNDRV_PCM_IOCTL_HW_FREE and free the PCM buffers while
dmaengine_pcm_dma_complete() is still running on CPU0, causing a
use-after-free.

The same race affects the dmaengine_kill_bh() calls in
tegra_dma_free_chan_resources() and tegra_dma_dev_suspend(), allowing
tegra_dma_free_chan_resources() to free descriptors while
tegra_dma_tasklet() is still running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D23
