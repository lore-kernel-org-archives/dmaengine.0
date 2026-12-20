Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730021;
	b=UDAamVOHnmsM0mwuYMuA65m5bF32K979EwtyoTO7rv8nwVw8IEEPvYw8MRcqisKeYz4r
	 8PGOolHTdV5hsF8eeTkvlYrNYnOZnxnXQd8+VoQ4FWiP4HDNnsQFg8M+1d4ZetZsp6fiV
	 Waxi+tsrMvmKv16wwet1BQX0+CY8m+NdFshwoBPXosioWyJ4GkipPeBKidt1HBfA0EE50
	 mLlS1euGV6bx1CDKtshOP0wSemsicpN1wW7b0ivXwY1rbk3AJaN0PxTNUhmaVWUr5BcKL
	 ycpLOOghC/GTndezpx9mmzT/G/yduZ3YLP73AQ0ljp1WUKc4z71zEKG2m1iPsmxFF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
	b=02rluksbpKaYpYX7wqT0v+VhIoA7aTYHsF7SlUula9TAj8dU4ubwj74S5X6Y9sg6RLVy
	 DFlx3pzQLHIYfPpsez9gUInOlIrWKNSg56AOOJGJ4fMDbAtGImCmwEyXT9WGDB8lOSFC1
	 saU8OXN1Yy4dLiluLIBexZPLnKiX0Sj+UujW4FQ90tn7wp8KnsHD+49zOH0KCZONlJyCW
	 K190Izgg5aQVDe+cEVrew8VufYK7bBos3FMwgiLuvOb5rePlQlTx9TtGIrI3znJkzzRpL
	 cUhJBeaF/YbYaDAJERfzJqvkczmw4fQzZ5KYzbxBbZy7BsDJqZZ9mpavHBmPCwW9SdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQUvXW9j;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455EC606A682
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455EC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQUvXW9j
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702fd86d674so2855842eaf.2
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730020; x=1798334820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=tQUvXW9jZTGQ6SdIQfKj2BHp8zVf26N6Z1GtvvUhKAOZzGEm1A5fOTMnvX9q06HdUC
         b3e6lExMAwqLzbsd1BiJpxnkkkDJJgkxiXsywRIbP6rUt+GAD3ZQGhQ2PViELxZxdH2i
         qcYm0lV7gyuxIJKnu1/v/h1KRsm4I1WQgwiINQ4kSnwYJ2jObT7qF0hdeYQXYBpkoxpO
         elnd8sv54eu5MX7XbzAUasUHO8GZq0rzSDEE9LuZUb/bsaZceq9xHnOWRzTsz3Y1DlAg
         8rXv1WUKkT7eqxbjOyJHZLJSjewC7c7DZ5xq1aLyKPcWIwlB/oL73EUCXY9XRyS4r5Pq
         nzBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730020; x=1798334820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=dq0atlXFA4+/RVKzAFk1JvE8ikHF0IH/T1gnjXqdXbY/zWihILYwuKaFw2QB7JFh+W
         piQHrPxrbXZXJTJacGajI1ndi0pfPjT7poDvX12AW/i3ScA0IWOeMvgJIbJs4ywCpF/W
         zTyyT6ZFlgco9l7oEey9S7CJ3kBacp/9MQiLvUNZOGZYLj7O1ipDYrOqpWLA+N79pRWL
         tVix+OqG3+izdcgToHMsE4MrxSEdUqvZMVfJZ58tpp816hr8AzlavHANT8Z55oGl3fAt
         vhB9Mr8uCawrGIkIm3E2mOPFOkLogOYBqeOFKf4uDgh9HQG/PhiymlU8jCrdbR15xqn/
         YAEA==
X-Forwarded-Encrypted: i=1; AL+hErHO/KIrxKLc+ahR55myqZAjEsRQT3shB0PU/ZSyPDesbDd692QX5HqYX1dOoNWYNv8Y0RAKbPYTJFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHRFOxRuYcIBCvBPfIKtDcLlHtLMyjHri98bQihePEwlZ7a8ef
	6CkzjgoVDqe/W/Nz2osLk7NdxOUsk4oQSmxL7AMXUKSdcgYroOit+VJK
X-Gm-Gg: AZFdTZfnlsu3I3/YEdoxxq7w4aYuKnapa+OiQV/mYqbK1VNjnlvajnGRAt2tTP22uaU
	hxeJL3YyDj7Rsm4PyR212UbkDjGhRU1u7xRc908azkXR298EPJVaqEJHzcDNKYPvDNwscHUg4DE
	S4qX7N6HKECtQ1oNqNO4Jk9KtUDGEnnGQ7Gk/16zqshY5gZ6mYxkfuDR39tCvjaDXEOctUgvLHi
	fcrvkykklbVc5WIZhgOu0iGhCX0D0JSEpxdgP+qS8R7bU2WljwEBE7bHnC7hiHireNYrZUuX9yK
	QU48yRR6G7uD+szhfm37koafcsRLBluVpVePCS8q/OeMVh0AExIDLJCwnUD/7rQt2BFSrvSlpqs
	5rLcEFqfXgz00mJLAgLeqIH13g7W7iq3wtPEHmL9gDvRnLbqdrL+PRehV9MgxVm3/jMH5RKVU5B
	ObAx1QX6yCfhC/L6OQuzU9LNb8mrUlB8Ji7u9oUM/JJR1Y16qAfJVRITnrSECjskhxOYvJWxRJs
	48UsgqnhJgmmu7yTY1SQjFwnJxbdVwuBxBDmh1IZMdVH9ggU/SB8CwurdEsKdQSzghpy/Cb5aj8
	40FTxzDD6+7sytGYaeab6XlBYtpgnlWLUWVmg8kQRT+XC26UiNQkVtEIJdx8h0N/uQgKXmszAOh
	W9RJd4c3nZJ/mtYpS6lzHf7vcBypqxl2XcGh5Fxe9ihPR6Rk70G2DLeonrTsdvGMN9VbwzJ9Nj0
	1EC+THO2m2op7ZUTZQZkBZ3rtuAv9q7TKpEOHq/UitvBxk/trCN4eh6gKsmbcZGh4YApoVYb6kR
	r3K
X-Received: by 2002:a05:6820:a288:20b0:71e:17e:50d6 with SMTP id 006d021491bc7-72ecab2c561mr1400279eaf.88.1797730020076;
        Sat, 19 Dec 2026 17:27:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:14 -0700
Subject: [PATCH v6 05/16] dmaengine: sun6i: serialize physical channel
 ownership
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-5-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The allocator changes vchan->phy and pchan->vchan under sdev->lock, but
termination reads the physical channel before taking either lock. The IRQ
handler also takes an unprotected owner snapshot. Termination can miss a
new assignment or detach an owner while an interrupt is about to complete
its descriptor. A sampled IRQ can also be applied after reassignment.

Protect physical-channel ownership with sdev->lock across allocation,
interrupt handling, pause, termination and residue queries. Read and
acknowledge IRQ status under that lock, and allocate and start each pending
channel in the same critical section. This also serializes updates to the
shared interrupt-enable registers.

Nest vc.lock inside the device lock when accessing descriptor lists or
updating cookies, including cyclic notifications. virt-dma takes vc.lock
independently when preparing, submitting and completing descriptors, so
the device lock does not replace it. Client callbacks run outside both
locks in the virtual-channel tasklet.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 67 ++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 34 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index b7f2fc6c7060..e66ba68cd091 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -217,6 +217,10 @@ struct sun6i_dma_dev {
 	struct clk		*clk;
 	struct clk		*clk_mbus;
 	int			irq;
+	/*
+	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * virt-dma also takes vc.lock independently for its lists and cookies.
+	 */
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
@@ -532,11 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
-	unsigned int pchan_alloc = 0;
 	unsigned int pchan_idx;
 
+	spin_lock_irq(&sdev->lock);
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
-		spin_lock_irq(&vchan->vc.lock);
+		spin_lock(&vchan->vc.lock);
 
 		pchan = vchan->phy;
 
@@ -553,10 +557,9 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 				pchan->vchan = NULL;
 			}
 		}
-		spin_unlock_irq(&vchan->vc.lock);
+		spin_unlock(&vchan->vc.lock);
 	}
 
-	spin_lock_irq(&sdev->lock);
 	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
 		pchan = &sdev->pchans[pchan_idx];
 
@@ -565,31 +568,20 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		vchan = list_first_entry(&sdev->pending,
 					 struct sun6i_vchan, node);
+		spin_lock(&vchan->vc.lock);
 
 		/* Remove from pending channels */
 		list_del_init(&vchan->node);
-		pchan_alloc |= BIT(pchan_idx);
 
 		/* Mark this channel allocated */
 		pchan->vchan = vchan;
 		vchan->phy = pchan;
 		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
 			pchan->idx, &vchan->vc);
+		sun6i_dma_start_desc(vchan);
+		spin_unlock(&vchan->vc.lock);
 	}
 	spin_unlock_irq(&sdev->lock);
-
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		if (!(pchan_alloc & BIT(pchan_idx)))
-			continue;
-
-		pchan = sdev->pchans + pchan_idx;
-		vchan = pchan->vchan;
-		if (vchan) {
-			spin_lock_irq(&vchan->vc.lock);
-			sun6i_dma_start_desc(vchan);
-			spin_unlock_irq(&vchan->vc.lock);
-		}
-	}
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -599,9 +591,11 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
+	spin_lock_irqsave(&sdev->lock, flags);
 	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
@@ -617,14 +611,14 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
+				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
 					vchan_cyclic_callback(&pchan->desc->vd);
 				} else {
-					spin_lock(&vchan->vc.lock);
 					vchan_cookie_complete(&pchan->desc->vd);
 					pchan->done = pchan->desc;
-					spin_unlock(&vchan->vc.lock);
 				}
+				spin_unlock(&vchan->vc.lock);
 			}
 
 			status = status >> DMA_IRQ_CHAN_WIDTH;
@@ -634,6 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			tasklet_schedule(&sdev->task);
 		ret = IRQ_HANDLED;
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }
@@ -940,19 +935,20 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -987,15 +983,14 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
@@ -1016,7 +1011,8 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		pchan->done = NULL;
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
@@ -1027,19 +1023,21 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
+	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes = 0;
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_COMPLETE || !state)
-		return ret;
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+		goto out;
+	pchan = vchan->phy;
 
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
@@ -1053,9 +1051,10 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 		bytes = sun6i_get_chan_size(pchan);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	dma_set_residue(state, bytes);
+out:
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }

-- 
2.53.0

