Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743359;
	b=Vjx84032zu6NbUsRhRE0XZjplZ3uURyme43sBxzj9RnzMy/KdsVRflYkmS45FXZ1cf5v
	 PhMrBPRRXiJhwoffIhZkUrZXGBxA+dw4ik2FOXL8DIJPA9WdTyCKLKKhqnZW1xzG7s+iB
	 sL0l4lTQ691YO6eeQ77hKybGYorOAOJOvViXc/gJI9YKPMd6sf2c1X9YCaI7T7tTqhOpG
	 W12K4TxmttCVNNKCDvN5j5DEKt8+zuapVnr4a5wL19IxfpLZVCLuKtnwjQBsUDc7zOjuQ
	 i4sEVhLi4XfFK516twwbvzaFncwx1HMy4jy6/gMzXrhdBux6v6gUsxpbeeWsj9uq6ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
	b=KEpouhY+oeHOdkvHeDXXzRlbw/czuqGpQSGDVNtAcjfYa5O/X3RPJMixib90wVEAVklT
	 Ac0+i0o7/oBD1QnapEBuKvn8nG2q8/YkYw9JHMQjDEkrKSiP+ghAzSWHpGmd+LYtPWZ7/
	 QGPczalvAaKPWJ/8wz/ugpqJeAXntEy8OEOqPO/YK3tJYRwH9K955XcKQyVa0eO6qPgXT
	 f85nbNfgSaduwfTtF4Xuc3ehyYCOg9M7wGpV2ZB3L+LDmGrF2Nli4w51Qa8thBzcFD7SB
	 3D+/Am9UB0RoiEkjbkQThUhuoaU4Cpk86CgYwozBTEhQgPvLVcVLokDThd7Mc3RPY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D4A606A6A5
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D4A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1519007b3a.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743358; x=1797348158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=DWm0HOsytg2xKfyQR9ZPOUBJ1Qcv/zvhQ9P3xeSlF4IYE/Od0zIJTyxMInZveIquCN
         b4I38kwKHrPphSWDQ/T8PdLgUqWQw3qpVv81mQ+4pE7xxeAtORy7CtTAhDJdYyjmzN5P
         /t2AhA1ju9T958tz33mSi88ZI3v0Qg5Q3NBzOpjE734zKomV7RznbNwaEJt7uAQoC52r
         xbdboA7GQM82Ef9Zgik8rgFR1BZGLO8RlCOBqQX4uDURaHHZqJBPgmvBLkfV7ExJbgZi
         iXaRgUCwyxp6v553QoX+J4h+oG+ogbfWNZL88dNk68ZhWv/Eye7AXENXS9TveulZcike
         S/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743358; x=1797348158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=Iie9X7HWWs4FNgJ+Iarr0m0keWx4yTh4LjFo0Xxkut7REnJcAowZHw8Sc12Qs9cpII
         frFjnbPvqjfQk8lBu9op1whwc0qJkkDba3Y0BjasEjQM1r6oFJwM4gZBCw0H2LFMNVrp
         fysVMxN680VK0K3pL3crsjAgXB97OoHlPlwchhcouRjlCVMpH59B0TBNsIh+w+8UzOn9
         YvqnONjfkHZjMkeJIpdFJ54rNa9Ia8Lwa3VueIwbzijckS6SK4d2hZTe709ZQQime+MY
         ENdKan8m9hCarsIe35b0W5rih0ZcNbgmFlm7b+E1DESEHKQZtonb6EaE1+wcJb/bsLnv
         B1DA==
X-Forwarded-Encrypted: i=1; AL+hErF4mA4G6LwFjS4CF45lK79VJ+ku176PP+yYkEyedHMFQfzEdGj3Q3JoGNFsgoQsaJt4v/AUiNWlPAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWKIF8emh3M2vReLZBjRwrE1lk3aYlo+H7Bo+jKvtJiUVh9HkD
	FX2O2NcypK5DJPChFBAW6ZLZZrGRkp0buHcD6DEcWib1CaR0jIdcMDCe
X-Gm-Gg: AZFdTZeSZhYwKRrSoFqcikcACpkxdHiJhgFrRQl/tzyXK8Wh+P/E9cyvM1ToQY9f2jD
	8TsR9yBBgOKFWS8CqdHXYpjgtgBdmsVJY7qDP3JeFUtGU9dhsri8jK6BbQFteRat7IqKJKlUPbp
	R/lkd63pPNIt4NJunRFa07IvRpjxPIHLQvObDiYC64v0kMYVwiFcRb0dhp3j+Wfm7Dcw2TmJg2I
	vQB5z0rmnIavCXFN4afS8/nPdX5sZXeRj9XHoW80+1ZcDYG3ffWsE1fA35LZuAybV7dXBI+G8fJ
	a4xd0Stgqn7sVp4l66EKrBxBAHdGCFMRRKBi6Ke0KK4qNTuh6IeX7sKOuqKBnalzFGHBcdaTu/h
	vDV28smenf4nzZY3r9dRCJLG6U9WVqCAN9pXAoquf1GLvtnT2ymjOHqyUyQ9MOBzCOt5vmUjwSz
	4poiid/bsvxgxpEN3UBzKdRlfiqgbGzJXEctofhRNyj50UxlD4+4JBmv5S3R8Ec3D8MTVXJu2d7
	sfg2A7lPy3RFA+g/Zoyk3bZ5/5hgFkjBw/+OQ6x/TnjxW+mL/FWDAmO33PHp21Apezn3gLbzuyp
	hVMoUDtjpMVnbGKnSGCd1HdgO/tPif0=
X-Received: by 2002:a17:90b:5483:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b5e06a62d5mr13351600a91.52.1796743358231;
        Tue, 08 Dec 2026 07:22:38 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:37 -0800 (PST)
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
Subject: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:40 -0800
Message-ID: <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
---
 drivers/dma/tegra20-apb-dma.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..2eca4a2567cb2 100644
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
@@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = container_of(chan, struct tegra_dma_channel,
+						     dma_chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +670,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1317,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1511,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1617,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

