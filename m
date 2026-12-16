Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379420;
	b=rIsRT85xfrF84BLPj2ycKHGv5VVBLDVqmEfLe8tBgOVMaz84CIRLnv4875CmPMTDUHHa
	 dGbCfMdzTaZ8PvuaXDDVAN5ZWjsbBC+Rz9/SNdwoZR3BKpbrNc1mQWX8kCJpAYtR69lH5
	 G7a8f8UMzgFzEEn8THBfwff1Cqsfj1ovzV/APuLRRuukEqDx+xC4AqMylvpLcIXMB8Y8K
	 j/jd4u4E7jRFyZnVfl6yvsFjqBKs1jwqhLlRIVDMFzG209MRQHiQPe1sNR2XQ+Ia5ZvJ7
	 sNnP8ZvTQta9nxkZdOl0YsyJGcNhLnMD+HH+tsYD0oITynJSm6g1pVJCIq64Il3wHaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
	b=I9RY9+vTw0lwNbYibksFTwIX4xBXEOw5e997cJCMF+Qp8GtotsKhn9NVDR2kiq07AS86
	 wNt3YtWtgS5oK9UKT6IlcXMVaz5T9UNwCUij9YorbBkhKqFhg2InK/4nmw5ASTHliZndZ
	 BY32OvVQwVFB8zSgFt1tEoHHZ1RRFGcHKXrqtS2ZwvKQ+5VBZyR+FJRlzU5NSlxb+Hcmj
	 CQnI4xMN4RNEdzI0FUpfMpx5gaRDFob6duu42pwb5XWXZOiAnnqRC+HEqC5yRHtoEOB0c
	 rQpZGH1Zvh3goeHehuCNHwncyLI7Bgzf8NA+uwNWrLuNxzyqxXfJVKj81XH0ECHYPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zyA/1GEa";
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C874B606A691
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C874B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyA/1GEa
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866154e7ca4so400276a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379419; x=1797984219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=zyA/1GEaW+MpYf4MTC70HeWIvEpEgkdJeolliiegC5APhTkCkxagYS804GczjlrPNx
         pF2geQbOrxfEDeCZ9EwhAVeGhtxYZyJqnMorjDo7sK1BLSZMtyu+gDabv72IFrPzMtxE
         2VQ5LB+Oj2YeuYrbMcJ5syVqLJWf20/zGPRAP+/rTEzyPK7+exdgFLco/pZGYT0LOHDj
         V8NcxnPFWnNRjIIcjfwiwkUWZCP4neZUE6XzNBIbgoj+I7HdULx9T6p36z3/tD5kbhLa
         zrTPElIsThiGtItz17rmCUmdlGf9pFHVoVTLwIbVV3DfgWkeRwG3E5LVgsIuNr+lE7wP
         y+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379419; x=1797984219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=Qgeq7dZwqIjaqzJfwkLxgrTXuIFhyXEqGYomuxWXVuaD+WE80jQKmy57rHswGwGNwq
         E7CM7QkN6TZpWVOMl/4t/0N/90lZHdUss7ET7RFKIsyqUtPM65zAi12AkdKGy5hbs97t
         bKTKTIBuwufvr1zsr1q9Fy5zuEkggN7LwrWnIdLSjhSRLtCPhTXM2MMIMQaSMpV3Sni0
         KCvMiQ+jyJakXpkE5TANPqKNRH4p64/GlhMVYaUXlb7CpsH2la2ZuK2zfkOCf5ZWMSTK
         dTyoknh2VY7VXFWYZiTS85mBQ6Pg+PXOhnfu0BQC17MMu1XojQb9OZFB+g+CXwh8yItV
         nsvQ==
X-Forwarded-Encrypted: i=1; AL+hErFtUXDx7a6TwqARX/xcgj3b5UAUHJjRFgafLzg445Sb1p74NB88dSCMvx6mX6BW+yKPi3mEitlOqTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIgjSV73YvjCqQ6bMVHw99iZIksTqVuH1t/fuDn+0cn/Bjqkor
	5nKbqNIFD0qcoOnjq6TDob/dNyW27rK7SfD4bUBTREAEZNFnlWy5KDEk
X-Gm-Gg: AZFdTZcN8ylSHX4Db4rThoF+33z3E4MyGFfqDNME5RE1y5dXqmjji2nT5epTqvbKDVB
	u6Lr6Gs9zN+JD6bdPd1D0EfXGbOChpg7xLt86j4Bg65qM12dqTdP5F7udKFwcuZRS8s7/9Pd+mx
	LinM6D48v3cOCrm1EasZqf4kC/hOszBRcogid9rvpO6Zg4ZcLgZPQBcFRn3kl4cQlz2tEI536QV
	Ijy0O6RCEfA9m5xIMHI/8jhpr7KIdzrRyKc2osgBcMJ3sCR+fHCaJx7xvpx1+xUo25n2QgMb5AI
	M9ROzcd1oh7bU/IfT72F7ze1gT2rwT598O7DpRgmszuxBZQBO9/QkVlbbhBUZiqX6HzJCezjpTn
	bFXZouhI4UaBz9qjFrZSV4Y9u7bzJAocY6Mla/LZ4hgk8Z8hEJ6heulY4Euc9XdGXOSui+Z8CWh
	v4Ocf5OPPK3vQgtTKdnKVpbs7rSYmcQI6RAvOlw8HDqP+P0utEuvhQE7nCMx5OLwXHHz32aK3Mb
	OEiFaA1BuEBuEG4MR448KXDlsnufabVWVADPnpQ5gxy68eS9d9YQMFOaUoQJ3WAKZNi3KCZ8usZ
	18mwv/K8SGzDbWeZSJvaXFfex2INiarvVwXdP8gPyOVsMPJnUr9msBCGOW/vrH/c/3fieJ4ChPc
	+/3FMSwL5e4fez4KAyqHM7sG5Slnf4t7gawmCZ5qGW4yXZmsWtLGXSx3IBzXHJAVy1jsnJrYI2i
	XZ6Rzc8F4/OUmXwO+S0bdHQerz2ZlVIKRNhNrmKuB59N5UlvkdAtNpHWgyx8ye/3mXnlkM9aTob
	ZRF
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr945135a34.28.1797379418578;
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:06 -0700
Subject: [PATCH v5 07/16] dmaengine: sun6i: detach completed descriptors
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-7-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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
index 5d39a2c0c2e1..c30e244e50ea 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -492,16 +491,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
 
@@ -538,7 +533,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -584,6 +579,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -603,13 +599,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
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
@@ -985,7 +983,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1001,7 +999,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

