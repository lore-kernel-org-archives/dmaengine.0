Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556790;
	b=I06D7TzQiFMzLFZVBdIFtqYy4bEDgz/LeValkd2e9i8lksJd2lZtj4Jm/o2hI/cV/suu
	 a13YW9l67OuLHbykMPwXWrC0LOml13Qqaq9xX05gkLvEbUFUHIw15T2NigVtRjOO9I2U9
	 uxxduRqRQjnHMsg8Og4smcDjVXEru1ooWYuelQ9SWfJf2M61iBYlDWUiwmzAU5vWiaLwO
	 O2ent8jj37TqFZNZ74wlX9RTqJR/0YXwp4U/ZdycTZ7Dy4WEr8B0fXWnqrfeQobhU2998
	 Pk7DHxqdk8wRcIrnt0nbnRjweXPkjHloMCOwXpKT9jKDkEJJ6fUp/xXy5/H1Ct4Q9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
	b=tP38KBM+kyIsg5ypTwh3xWywDfOtqnTWxhscsJiQgvNy4yh9KxcgIJ5m8Nxch4GUopW2
	 omeZj10iSsJcg2V+Xl/m5GtBfyFKP1V1PFSzqH6/nyEH8h1nqd/xocuuTtgcJxxBrzBif
	 avoLA5cV83o8pTADFerQT+RJr3e6Bobq7XQsA787ReT2g8eSo53VvNgwPPj6Ej8vofcMc
	 ZplULfjrAPD7U5qQcvzdMFQQDDRwd6RBuVEdXH7CCV7mtU2NZ7RkvK+MPw4aBo8e5pMZ6
	 nl3cMNiuocZlcEkkWsSaZtxLwC6Q1o+uaUlZwtyt5Orxly+xrQRpO1B2MBlfkJELk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC66606A692
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC66606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2417345b3a.1
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556789; x=1799161589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=CtZvvBOLw4OwlRC3c7X6CJd2/r9NZZ92aKy7O2qAFVOjXH7h7HGfO+gY2Q3Urzg0bu
         8IrImj3bRP3rqVayTb5Lo8yplf+CIXIWVxMJ9dbqf6qt83h9ahtBVnMuLkgwyOrROdn/
         YMta/5Ju4nKIQ0k8CVBfqrEXQVVtKPL81N8T9tRGl+rdV89pHPt6wmrQuhYDD42K6yUk
         DVYonQy3S0mGmjQYJhb4CKAYUkDW8hGoEdnArBrhFKKLtEXlIeJBbKGTjdCtw6VzHht4
         JAQihirDtAPk630g2HtjJRvwwQq8JQyvEWuXd6hW4Ns568y7DS/FanSqe2gNOGCS9p5Z
         eRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556789; x=1799161589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=Pur4n1HzHgwysYPB99P4eoTuHdlWT0eO1QYash7fq3uIlbX2e0ivJSxR4GpGmuHGO8
         HTUnMZd3szAMdAYd21GjvK+/Z/7+htt/ZHkZXhqckUL7r6OgrPvPMO/QVd4HXf9mMa9m
         jew12HxxK6Fr197edrzB+EWcb6kWddk69C7rJRfJITmud+PzIdRDQb2rHI+1mwoXtrof
         y3hwZ/MkWwBq1qN7pnpoig+Pc/LU40XyFOSDW6I0AaC2KvX00Z+aFe5e2YGWUuYYNurk
         QkZ6LZbx6kRQLR9Sr1gFYgdMe/BxqYqvE03HbohQjeJDDM7vUYdmU/NyfE9O+3y/EpGG
         3ntg==
X-Forwarded-Encrypted: i=1; AL+hErFYjJqZqBfzOnB5wSFaSNzwPpxLGMfWuDdUr84GXt74Ld3BhRqHja+n6I+qD05M4TNd5TuZHueZFv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqLe9HYQt3IC0FXWWx+ar1V0hkRsP6repHaY+6DgVQj3+Qdqxw
	dvgzrrZsiZuPNfpJIQM2bqLwlFFUpx7mUCDqP2zmNGrUNhhAV/UnPVfT
X-Gm-Gg: AZFdTZeDqZaNdF7egxEKoAfbvmuR0NVIFdjgtxcIGwyFVYlfKZKxiuyX9pFdoD6O0nP
	NcbbvUH1kb+1fMqAx3+AO0CnEqoNFseZI7ZogxeUzdA/trRalLiBqeRVra/AXtSaTl+dDTCK6Wi
	xLemvlYxGg+2vybeWtj6Ezn3U97RKEM+wLb4YwV6bLZsL7N7IJcQ4NgbsGM5MC9/abSFmaT5W7p
	WMx0x5AZ14IXi5u2bXjTZk1jYdMpXk7iYgVKb50EgzMepuev6MQjAV4wN6C/D/zoOAojC5oajk0
	iXC5FvFvmFC28iVE8D+d3XND+B8VWaNT8WlmIXs4OI5WEF3N++z2D9ygNDPhuhvlZuULZaWRRs0
	MRh34kzoCNL+6Qwj7DFzWkYhMGHq/7TE1FEpufZHneI1Kg6ERyiLhKV23qohT2bD8P/m1iXXhal
	7/QYnM8zA5t5P4ffu7YJ6WHetDI/xmknhY6XCNRujOF6kblEl1Y+HuRoPqGwuEKBz0rFyAmdEsH
	BtIzI7qS8VEdtMguWvPCyHjfm7eeEH8A/U2BZ7FgTDW5zJTmF3JA5Dbu0aKTN+BkOqfawANBClw
	VvbgxZP6evbQeyILrwIiDDvE9AhJcRxDj1iA//hE1LrN2NeovEc=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr17252826a91.10.1798556789043;
        Tue, 29 Dec 2026 07:06:29 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:28 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-tegra@vger.kernel.org
Subject: [PATCH v6 23/29] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:55 -0800
Message-ID: <bad1593d25bd6c829e3aed797a940ad6350ff9c1.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Switch the per-channel tasklet to dmaengine_*_bh so completion handling
runs through the shared per-channel deferral mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/tegra20-apb-dma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..4c8644690bd74 100644
--- a/drivers/dma/tegra20-apb-dma.c
+++ b/drivers/dma/tegra20-apb-dma.c
@@ -194,9 +194,8 @@ struct tegra_dma_channel {
 	struct list_head	free_dma_desc;
 	struct list_head	cb_desc;
 
-	/* ISR handler and tasklet for bottom half of isr handling */
+	/* ISR handler for bottom-half processing */
 	dma_isr_handler		isr_handler;
-	struct tasklet_struct	tasklet;
 
 	/* Channel-slave specific configuration */
 	unsigned int slave_id;
@@ -632,9 +631,9 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = to_tegra_dma_chan(chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +669,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +818,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1316,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1510,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1616,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

