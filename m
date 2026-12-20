Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730022;
	b=KedMlab8jUlEidhSVGx0fcPJxZoaGmY0E87wLB45ow7DfWY2NXPehjnBldCTYeK4TV1J
	 DG2TT2JzkLlpBtWr+n+KdSjfpyl0TtNyvQ0GioD0WmNxUBTJI8SN/1f9T5xU4xUEbe5zg
	 smzZeVaJthmjWeBUm7T0zXdt7Gyi0NIzwVbsxwuFirUkbTusakUj4+os/8aFwovCuoicB
	 5F0p0oeFHyABxUwdDRVr6Dd5jHqcyegUc1IVcZMvkavXQa30wO+Yb8I3bs/8VZLIiOkwL
	 8RQYRb+NcrdJtXjB6c2WbvPI9O68cI/4jsvNaIVRvXb2gO0Ji71Ajscdk5JdX9exh8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
	b=i74BQnIVw1LKOGshHHDTd0/Up2bYUWohZGPWryA7cSjFiXijPTXHCXSGMafDSNVDUEuk
	 A0zD/ELmRjP6GLc9hu2FFvdRjwRRJC08Dclr0OmFYu6ZQ+u32s+5V0aAOpnl8KY79Fz7r
	 Qs2a+xEUiLxowAcBqHr3RGELTMaQlomedizrL9CoE74mYjURb+xfGyZzMdNEUbFFzEfGU
	 S5rNgMkFfHnLDv/yZ+zTTv/mp7LXgw/eWLtkfqLdnj937XI5HiZg2mQzDE2T4+fGP818Y
	 LL2z8Gwdr025jdcMTAsrxCNGIB1xUMQRKPDOnwbBDidbut8EsdceIi+VgR3ijxhm0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMV9RtZe;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641C0606A6A1
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641C0606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMV9RtZe
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-732af8e9c59so24493eaf.1
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730021; x=1798334821; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=EMV9RtZe1qLh370kTs+i92qNrlhe0Cu9sC3KHA+OGLpUeHknQbMjYM/AUOQuCpFBA1
         tU8XbrKsnOeM+nyvfPZn4vh6FReSJS4vD2JzDu+bDimtyCVwkXQHe2H5W8dQ0KbXhoVv
         MBHO+3Zkt7yqDEqoakhTrbzLpN376GOBLtzwvRwVHTZPsum0Y3DyqkyxWeeSdpZ/xvcA
         ike94Jwr+wJ74llEr9zCL9WCgBxlKlrv5RHZ55ED/sx4PjQQ0lu8SWXThsMD1EFwMqT8
         QfnrlNs0gABHXlGe+jfe2lZqhcaR4ebsacWJ5p2vq+kgpbmXAR8oUTJdvYgWHhxsC5SO
         22lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730021; x=1798334821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=ZpMNq0C7ZpgTGmk09YdDEwwiDEIetBktiPujkC0u9GH8dZTuiFfvnz/TMNnzAtz2AT
         ZNDDZKvdnrzyws6UUMWEfiH0Ql6cHnp5k4nt/HWTEW9OumThC40nApAfbe+Z1Q1RP44b
         d3PFOmSm0y23tJuS0tuDHvgpJMvJR2ZfRuo4rAQu0YuomGgdR8TKrgVO0WGiuf1+CMV3
         FiK4j8VtnWJg1pMch0PQ80Lw9KuFQDX4TJuhg2j4G/Adg+yqgFMsfJobZzjARX3YfA/z
         Q3QcxkzV6CaoWwwy9iipAvFA1zlLREZ5Xvfvn73UTODgsVvT2zS12m+S7OjRrb1iatCR
         6xtA==
X-Forwarded-Encrypted: i=1; AL+hErFIxxkF+ssU2w49PwM3IyPFvD5UqR/8h+Kvsu4FzSo6pWrE5agn/B9zxwsI2A8Uvbgwgf2dfIWDOHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgFJQcrEmidwzUlREfFQvDHLa1bI8jdjqAA/oEDBEP1REQLYZz
	Mb83l7Iq1T+P1zgzaymFvXvt5LTd9JOAsz1kyogBoKclQkmtDhgyZYyD
X-Gm-Gg: AZFdTZfdfrFqt4XaurX1ePkrQU8ztHopwqR6JizjD6f41pCnDmS7+tTRt7Bx3+33qDb
	DmY4/WxUK5QjPllPGWmnDytmLd+3HJvtGSd94ud1DEVdlZzcdJcBYrtYeoQKqcev0mebpw/ppTh
	sj0l5xuyHVcSCSu6iOmksl2ijK/q7LI5sEJjI2I/vAJmlUzE4AVQwW3WOx15DZopM3hefm5G1y1
	9IV1x3aXv9ygXaC3LtRDtbTsJQXtw9wE8Nkvip0+4O+b55GHPDldCVJoc7X5SDYU832YYZj8VOT
	zBL3qQydmUQ0s+vU0ceON6kmtSkKu2XI3XFAG2x9yHN1OEy/pfF4BGdvNwe3kTCqK9pNKC/VMpA
	WhsMKewZaLQsbYIFS4LYh8yG2VJxY7/ZWizSn8RT/dfXYdAOkvAjGTOJKwogKpaYVDD1hEbCPGT
	JI1kmJAIw0GNRCIgGlHkV49qJ11WvF1RGVBnIUyxxhmfvXkzAuR32dUVGVr0ADC24KM4fvHXs8D
	zuqa0PtoXooAjRNdW6qJF7Fh4t+ZJgpGEKbrqG4/JUEA6G+mGrBaISO7qI8tDGTCgAkkvObZ3M3
	idw/4/dzdvrf5RYTbvMD6OnbtxAlnXjIB3fbP/GWA/yv5yc0woDzGGRd7ywpdqdeWDod5YhpH+D
	tnqN+aBy+eIXHURdRs+cGCA3rpePM2eh5HWUeRGEJvY9TsKGt9MZsCxk+fw9xYCsf5cCdYA4Tpn
	PQFzJE0BoZmtf/EcAyU3YBG7VM51p1uyh32GN9hd7IDzYIi5LSF/VxbWDURDMvwfE8ISA447kqa
	g0l
X-Received: by 2002:a05:6820:98c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-72ec55da4a2mr1978485eaf.29.1797730021319;
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:15 -0700
Subject: [PATCH v6 06/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-6-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

Finite completion publishes a descriptor to virt-dma but leaves pchan->desc
pointing to it until the allocator runs. The virtual-channel tasklet may
free that descriptor first. A residue query for another incomplete cookie
can still pass the retired descriptor to sun6i_get_chan_size().

Clear the active descriptor pointer before publishing completion. An
assigned physical channel without a descriptor is ready for the allocator
to start its next transfer or release it. Use that state in place of the
completed-descriptor pointer, so residue queries and termination only
consult descriptors still owned by the physical channel.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index e66ba68cd091..cd5ab3524891 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -498,16 +497,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	if (!pchan)
 		return -EAGAIN;
 
-	if (!desc) {
-		pchan->desc = NULL;
-		pchan->done = NULL;
+	if (!desc)
 		return -EAGAIN;
-	}
 
 	list_del(&desc->node);
 
 	pchan->desc = to_sun6i_desc(&desc->tx);
-	pchan->done = NULL;
 
 	sun6i_dma_dump_lli(vchan, pchan->desc->v_lli, pchan->desc->p_lli);
 
@@ -544,7 +539,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -591,6 +586,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -610,13 +606,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		     i * channels_per_reg + j < sdev->num_pchans; j++) {
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
-			if (vchan && (status & vchan->irq_type)) {
+			desc = pchan->desc;
+			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
-					vchan_cyclic_callback(&pchan->desc->vd);
+					vchan_cyclic_callback(&desc->vd);
 				} else {
-					vchan_cookie_complete(&pchan->desc->vd);
-					pchan->done = pchan->desc;
+					/* Completion transfers ownership to virt-dma. */
+					pchan->desc = NULL;
+					vchan_cookie_complete(&desc->vd);
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -992,7 +990,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1008,7 +1006,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

