Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934140;
	b=Pu6PqM1SjUyrTa+4RgTCEudlNHHDoSjzOLnCwR9NMqiaDLC1oR/QtqlAsSxfE26uy+eZ
	 lZfoLV4uEYF9fFU1p+D5HZBT6VWmciyJcwUjSSwVXRiwmol1VMeCZoebFxyxJisxGvE1i
	 32Kd9mSq33CU4Ny+yfIoPP4Za0QoiBh0rDfgjtRrqgKYlk8K5PAN2NfabTQ6m7MSn6Tp0
	 8xHL/rVSJ3Sa+ADRpJK0+t2gzfZGu6DXaJJmXB7cjEMo0KDV8pds8QDWZpu+qSikA/eHC
	 pUFxSPj5N7RigFF/qnW0pWJJSUzGFfdQN05cOClhf9oWHTqBRDZCXknEDgInxItFe1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oqnLYmabgF8Mssbj/g50KwVG6EHStUcx95SFTomhkwo=;
	b=IOkdnIsk4V/20/Lt1D5KQ17IjuvwnY0EQ1fhEyn87P+av8xQsHhwopccpJHSEf8sKpLv
	 zLja4A7paCwl4MBVlbxzhWZDAAkLws3cLjHfOmhHTq2HpJj1l5EV4ekODVVUs1Ui32XeL
	 lnuzUwgm6dmVoyw6nXELu5BTEV2Cwifw2SJYMcYK4h45sTPHVgXR16aki7sbquT/wmIdY
	 znhOrl79b7GyRHcneat8RShvTNFJmts101pt0zIaVE/yLk8/iW24P9wyGu6tlas0NXsWC
	 ZYErx6O1RH+JtFRXoPhR152JiolB+Lsob8sr+ufoPHJzcqTMTAsi5XgWxIdzW6/QxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNyvgv+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F023606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNyvgv+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815391F0092B;
	Thu, 10 Dec 2026 20:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934139;
	bh=oqnLYmabgF8Mssbj/g50KwVG6EHStUcx95SFTomhkwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNyvgv+430V3FHyGqe+w/MlRni8+L/AbtQYqpS5lklB/yI2WI/Kb0rV8ilavp2XHs
	 DeAWuSoZLNzuhO/OMo1iYj+ZSFb/BVgbj282X22oeeC2WA+bdoT8zRrNVMiJjGMnSc
	 SirQK9aQHnBF6S7TTB0Vacy1DsO4mcnmgzbhQuR2mqQcaMzRlBdl0bm1S+JGJfBH2x
	 3Le5LAwZBCNboA3jc7ZOG+0+NggNUVLssuPhFb4HQOhiHTWKFh2DfYjr2qzGycwfBl
	 D3uRISLETkRNtjjv94TxsyyA1dBJfNcNWPv8xC3LRfJ4EjoneqX/XhaEF+O1rfO8hX
	 LX1RIGI7vm/Zw==
Message-ID: <sashiko-outbox-262007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 04/11] dmaengine: ptdma: Unmap descriptor in
 pt_do_cleanup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210200719.3541000-5-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-5-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:22:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dmaengine: ptdma: pt_do_cleanup() unmaps DMA buffers while HW
  is active
- [Medium] dmaengine: ptdma: unlocked dma_descriptor_unmap() race in
  pt_do_cleanup()
--

commit 49e18fc204bccbfac2bdf7e92b8f48ce6a1407cc
Author: Lee Jones <lee@kernel.org>

dmaengine: ptdma: Unmap descriptor in pt_do_cleanup()

This commit adds a call to dma_descriptor_unmap() in pt_do_cleanup()
before freeing the descriptor back to the slab cache.

> diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/pt=
dma/ptdma-dmaengine.c
> index dc6ce4a3afa9c..8e2bb6868158a 100644
> --- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> +++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> @@ -91,6 +91,7 @@ static void pt_do_cleanup(struct virt_dma_desc *vd)
>  	struct pt_dma_desc *desc =3D to_pt_desc(vd);
>  	struct pt_device *pt =3D desc->pt;
> =20
> +	dma_descriptor_unmap(&vd->tx);
>  	kmem_cache_free(pt->dma_desc_cache, desc);
>  }

[Severity: High]
Can this unmap DMA buffers while the hardware is still accessing them?

Active descriptors remain on chan->vc.desc_issued while in flight.  When
pt_terminate_all() runs (for example via dmaengine_terminate_all() during
ntb_transport_free_queue()), it splices all descriptors and frees them via
vchan_dma_desc_free_list() -> pt_do_cleanup() without halting hardware DMA:

drivers/dma/amd/ptdma/ptdma-dmaengine.c:pt_terminate_all() {
    ...
	if (pt->ver =3D=3D AE4_DMA_VERSION)
		pt_stop_queue(cmd_q);
	else
		iowrite32(SUPPORTED_INTERRUPTS, cmd_q->reg_control + 0x0010);

	spin_lock_irqsave(&chan->vc.lock, flags);
	vchan_get_all_descriptors(&chan->vc, &head);
	spin_unlock_irqrestore(&chan->vc.lock, flags);

	vchan_dma_desc_free_list(&chan->vc, &head);
    ...
}

On PTDMA this only clears interrupt status and never calls pt_stop_queue();
on AE4DMA pt_stop_queue() clears CMD_Q_RUN without waiting for the queue to
halt (using an uninitialized cmd_q->qcontrol).  pt_synchronize() only calls
vchan_synchronize() and does not wait for hardware or completion handlers.

Unmapping an in-flight descriptor here tears down its DMA mapping while the
controller is still reading or writing those addresses, risking IOMMU page
faults or silent kernel memory corruption.

[Severity: Medium]
Can dma_descriptor_unmap() here race with a concurrent completion handler
on tx->unmap?

CPU0                                    CPU1
pt_terminate_all()                      pt_core_irq_handler()
  spin_lock_irqsave(&chan->vc.lock)       ...
  vchan_get_all_descriptors()             pt_handle_active_desc()
  spin_unlock_irqrestore(&chan->vc.lock)    spin_lock_irqsave(&chan->vc.loc=
k)
  vchan_dma_desc_free_list()                dma_descriptor_unmap(tx_desc)
    pt_do_cleanup()                           if (!tx->unmap) // non-NULL
      dma_descriptor_unmap(&vd->tx)           dmaengine_unmap_put(tx->unmap)
        if (!tx->unmap) // non-NULL
        dmaengine_unmap_put(tx->unmap)  <-- double put / use-after-free

dma_descriptor_unmap() does a non-atomic check, put, and clear on
tx->unmap.  pt_handle_active_desc() (and pt_cmd_callback_work() on AE4DMA)
call it under chan->vc.lock via pt->tdata.cmd or ae4cmd_q->cmd, while
pt_terminate_all() calls pt_do_cleanup() unlocked without syncing them.

If both sides observe a non-NULL tx->unmap, both call
dmaengine_unmap_put(), causing a kref underflow, double dma_unmap_page(),
and double free of struct dmaengine_unmap_data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200719.3541=
000-1-lee@kernel.org?part=3D4
