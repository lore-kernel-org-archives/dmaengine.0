Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249807;
	b=kAOW5S/E9MgiGsBjfbBygZNw7P4qhzQ5wmMn8ZWUEDHD+SNNKyxc1s4bkt6GvSWSfnXv
	 Z8FYr7mmunfo14fbKaCCPsidRuP0TMSIkkMHkez44XB/WLCen5w6WEyuR+oN+RkqJjiRU
	 p7hb8NB/veh7nKMKh2aY+FBf1mYtwodf13ZRpnZ/j7BRCKyncaTxmcTSYyDhe4Nm6l3HV
	 a03foNu4jYCUFn8oi/D71swPxq/xfuIv75S3qUfOBwIKuFNlpscyN047kwYhCIgB8m5VW
	 OYhUEGPLCKrmO+dQJHbco6NjlMQGa8Dchap27xu8vWr2ZC7TDWY8cGhVQBcEZi1DG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249807;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Y07tTQAKVmafOgz9z0v/9hiAta4gjkWeuaHUgBoz0kI=;
	b=GnSltRxy8GQu5IW9GzLNxoelh3MFc23stYIhucChtOp/9qhSMsxf1990VBv21LBvlxav
	 io/Jl8FsW+32ncR+Zf8YOg+yiTrM60QAkDya7PX/PeEr9WLZiCIdY1N2IsTdyaNeyrb+t
	 MigeHNSRn7URiKAEwocN/wDSLXz4YyMnNuJeLdVmlsWLGcq2RNDqcuI0LYC+3dSEYRty0
	 BpGJ/xoA0xH2kGRIr0RDCnG5oiZzV9eAUBB5jNAHcIcR1yjz79gmScDZ7sYwvWaaq9ssr
	 3oaNc5vrj/oqReldPxGaElr5dNHQR3x2skWE2tesvGK/Y9hEecuHm3OJpUGvp8iyIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mziE208S;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B33606A31D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 12:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mziE208S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Message-ID:MIME-Version:
	Content-Type; bh=Y07tTQAKVmafOgz9z0v/9hiAta4gjkWeuaHUgBoz0kI=;
	b=mziE208Sh5lCzy6GmFffR63L2LUN4nxOIrQC4z/sZU1tZXrTp6X3G1Wp4yukzI
	tMHhWaLiB3b5l5aBjagUVC3XLTTq2gbMeeTowBkjvzeCgkRdYSBDkV7NrQ0hKji4
	Sm8Ky/hrxWHh1Dz1njw04RwJBUm0m9s5ofq3XV+cN37Ww=
Received: from thomas-vm (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wA3JjgF2x9rPkqLOw--.35942S2;
	Mon, 14 Dec 2026 20:03:20 +0800 (CST)
Date: Mon, 14 Dec 2026 20:03:17 +0800
From: Thomas Zhang <zht_304@163.com>
To: dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ax_PiB93dax4ZH2V@thomas-vm>
Mail-Followup-To: dmaengine@vger.kernel.org
References: <20261214053147.372439-1-zht_304@163.com>
 <sashiko-outbox-267858@kernel.org>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-267858@kernel.org>
X-CM-TRANSID:_____wA3JjgF2x9rPkqLOw--.35942S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFW7XFWDKw1kCryxJw17GFg_yoWrtr1rpa
	4qq3yjgr4qq3Z0y3WxXr4jqF1j9Fs5trWrGr4UK3sxCrW5ZrnrKFWfta1q9a1DC3s2v340
	vF4qv34rAr1qk37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi2g49UUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6gibX2sf2whNsgAA3+

On Mon, Dec 14, 2026 at 05:50:41AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can omap_dma_abort() return while the channel still has active bursts or
> FIFO data draining?
> 
> Unlike omap_dma_stop() right above it, omap_dma_abort() does not call
> omap_dma_drain_chan(), omits the DMA_ERRATA_i541 NO_IDLE handling needed
> on OMAP34xx source-triggered channels, clears CICR after CCR_ENABLE, and
> skips mb() and CSR/CLNK_CTRL cleanup.
> 
> Because omap_dma_callback() immediately calls omap_dma_start_desc() and
> vchan_cookie_complete(), the hardware can still access freed client DMA
> buffers or linked-list t2_desc descriptors (DMA use-after-free) and
> corrupt the newly programmed transfer.
> 
> Can this reuse omap_dma_stop() or share its drain and i541 handling?
> 

This patch is intended to workaround the errata i378 in AM57xx SoC, not
to add a full error handling. 

Here is the description of i378:
" In case of destination synchronized transfer on the write port (or source sync with 
SDMA.DMA4_CCRi[25] BUFFERING_DISABLE = 1), if a transaction error is reported 
at the last element of the transaction, the channel is not automatically disabled by DMA "

It's the "abort candidate" case in the reference manual. In this case,
hardware will not drain the FIFO but just abort and "cleanup" the FIFO.
So, I think it's different from the omap_dma_stop(). It's not necessary to wait 
for the draining completes.


> [Severity: Medium]
> Should the OMAP2_DMA_TRANS_ERR_IRQ check and errata i378 abort also run
> for cyclic transfers?
> 
> omap_dma_prep_dma_cyclic() enables CICR_TRANS_ERR_IE and self-linking via
> CLNK_CTRL_ENABLE_LNK on OMAP2+, where DMA_ERRATA_i378 applies to all
> channels.  Because the error check is in the else branch, a transaction
> error leaves the channel enabled and self-linked in hardware.
> 
> The client is then notified via vchan_cyclic_callback() with
> DMA_TRANS_NOERROR as if a period completed normally.  Aborting a cyclic
> channel will also need to clear CLNK_CTRL_ENABLE_LNK (as omap_dma_stop()
> does) without freeing the descriptor via vchan_cookie_complete().
> 
> > +			dev_warn_ratelimited(c->vc.chan.device->dev,
> > +				     "DMA error (csr 0x%04x) on channel %d\n",
> > +				     status, ch);
> > +			/*
> > +			 * Errata i378: the channel is not disabled by the hardware after a
> > +			 * transaction error, so make sure it is stopped before a new transfer
> > +			 * gets programmed.
> > +			 */
> > +			if (od->plat->errata & DMA_ERRATA_i378) {
> > +				omap_dma_abort(c);
> 

Accept it.  Will update it in the next V2 patch.

> [Severity: Medium]
> Will clearing IRQSTATUS_L1 before omap_dma_abort() allow a spurious
> interrupt to prematurely complete the next descriptor?
> 
> omap_dma_irq() clears CSR and IRQSTATUS_L1 before calling
> omap_dma_callback(), while CCR_ENABLE and CICR are still set on an
> errata-i378 channel, and dev_warn_ratelimited() runs before
> omap_dma_abort():
> 
> <hardirq>                             sDMA
> omap_dma_irq()
>   omap_dma_get_csr(c)
>   omap_dma_glbl_write(IRQSTATUS_L1)
>   omap_dma_callback()
>     dev_warn_ratelimited(...)
>                                       raises another event on channel
>                                       re-latches BIT(ch) in IRQSTATUS_L1
>     omap_dma_abort(c)
>     omap_dma_start_desc(c)            /* starts next descriptor d2 */
>       omap_dma_clear_csr(c)           /* CSR cleared; IRQSTATUS_L1 stays */
> omap_dma_irq() re-enters
>   csr = omap_dma_get_csr(c)           /* reads 0 */
>   omap_dma_callback(ch, 0, c)
>     vchan_cookie_complete(&d2->vd)    <-- DMA use-after-free of d2
> 
> Because omap_dma_callback() does not check that a completion bit is set
> in status, the csr == 0 callback completes d2 while it is still running.
> Clearing CSR and IRQSTATUS_L1 after stopping the channel (and before
> omap_dma_start_desc()) avoids this.

Not sure if it's a real case that additional event will occur after such
abort condition...

> 
> > +				d->vd.tx_result.result = DMA_TRANS_ABORTED;
> > +				omap_dma_start_desc(c);
> > +				vchan_cookie_complete(&d->vd);
> 
> [Severity: Low]
> Does this leave d->vd.tx_result.residue at 0 on an aborted transfer?
> 
> omap_dma_probe() advertises DMA_RESIDUE_GRANULARITY_BURST on OMAP2+, so
> callback_result clients expect tx_result.residue to report untransferred
> bytes.  Here it stays 0, and omap_dma_start_desc() overwrites the channel
> position registers before vchan_cookie_complete() runs.
> 

Accept it. Will update the residue before omap_dma_start_desc in the
next V2 patch.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214053147.372439-1-zht_304@163.com?part=1

