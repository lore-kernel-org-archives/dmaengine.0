Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379430;
	b=3JO8s4MSFpbzcyF3C2EAAkm6+mQYu/DFa75Tms/CH19ij7HTpG5Dh1bGHegraXC2dgu2
	 De6+W1+y3dHcOY5AItglx9dDkUiG7Y/OTVZ85mdIs8QMyDhJT1koUFc6xk68HGi3kA+Ag
	 FFWVD036cU9UOGl12Evg0cG4kNTyArn5BGTMnUkfz9bLEpNnP3U2Lbe3T/ymUjJLjXUkR
	 MqAKHAycaeO3zdej2p7E+Jy3FKnYNPwxGXCQ9Fz3ISiW4RxfK4o+tj8MT9T16Hpo0jJY6
	 2FRUXCv+R+/c2JufI+QE5NFalnjyqh2OXkKpA1/ywe5ldDYvS1bJ0FCUyuQAFeliFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
	b=OTh7hxH6Ra5HoS7k7X5eJJ3wFGpik0BiOL1kWgSBtE9GSUpxCR50sHdlApuqlhLhDzDr
	 xxfj7WeHxPhKZ5/ssusixhcUa7OKcdyJu/WcndujRlMPzmW1nnZHprA3bA1/GySFKj5Yp
	 NYvlMpPv2sc1vNn3tPJAtzS5zZZSgjNRVjgwseCDVL6cqdZWCurWQ1ipWQOrYyZT4HYuG
	 xxj8GsSMXgd9aiA3Md//TzXE7mQWUCHokzJkDLH/r+djQiBZJ35DvTDuiALOxA21C8SSE
	 lyrMy9uE+zRHeoUFWIpF0RijI4FmxWq3xWXOkCUgQC77QgcARJNo+B1n50RIWe7W80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcLyYCX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3AE606A6BE
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3AE606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcLyYCX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86473d9d91eso677942a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379429; x=1797984229; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=sYcLyYCXY6GRNTGPQeJ2LngSjQKostzV8chhFKvKD/oDv9OVGmIZpT7pf5+1PuH7bf
         ax6wEccSaP9LxYlSdD3QQ/DD8PinOOj/vY02HRfhoY4RKaXvTrp8BXm4lFzzwabOmVzK
         9rP0/tOJ2ZRXL2g67dbvVBHkSVKUPLo/PJ3sllXicoz0sThQqzkfT5qyph2f61K2dIrj
         DcQ8xjzQYYJcsCELBfJosVrHMp+JyAeJA4jowYLzd43yrZOtfKCTtUgkIo4VcS7/sZ+d
         Js3DNsFrwHl82csdIHAyEP05GStfJL8zVL6rsEw1vKEC1mOKfzAppwkmPVsDLkZ2foss
         vabw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379429; x=1797984229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=2RTOWlDCI9ZRNDhtSr0JgZ83neJUO+2XVZ6x7PgeQQhX2+2Pm10bvHO8vMzTn1lbb+
         kkh9Ry+OJCk4srCKZ2V4Q0DQ/cafOoPJ1rhtW7MrYVdO/BU71u14Dv7FWNckS+K6F2Om
         DpHWCcSh6/xlMRF/42HvxihcJvLyFP3q3FH7e1PzD0GjxnzSPirDNvM+BFJ9fuPGwK8p
         aZz0Fe57R8C3MO3+tTJL88wvZxLuh+YOQprEbuTSodIDVlbbQpma/YQi+vQT8FQvIodA
         +CLGJJS8cT6OUjasQ9ZPUH5Dag2BqDc3odIuhhoO/ZXzjjc01VYHTqGD/JwClCD1+dP3
         M5wA==
X-Forwarded-Encrypted: i=1; AL+hErESfkCmUKCaDnvwRZ5GX4gzYriLNSv+VqwiUv7truPfnpJws9QacNeJEehb6Ph1vsnGXPDIJRnvcYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/lJblBwdytOY3+a1LYYfkTon2Ayz3o7+JGPEdRRRLDuPvf9/C
	Rjv2n+ajfhSwKdz6B/CEoKPvLJkSXtdn9+AyhcNVPFzGfr9sXhMBp38R
X-Gm-Gg: AZFdTZckXWAlMhRVFjsyjp8vHy6GDGg4ffzNyTX1vguzLW1zbRwSFs3tHAs8TJcM9f/
	aumQXn9eAo0bm2uf6wYq0xmtnxXGnO0NVJM6YiOgF8mUn3riP7q34N+bDqTr14JGrhOP/+xfmey
	VsbHD3hfdNLBAp3Z4vpx+1+9YAoGzguiQzSMuEx1xCbVl6GN4gm0o3N/5eDM6azoL81SrXekK42
	74DVmSTa9zIpap0byOzA//ZKQlaj/ST6+Q4JRZGMGnBAYnd+SNZv0G4qPCsCTlfLqSqka/q/kwE
	uMz+O8FnC4jskNhWKtsYQ63rqs9aWk11qODR1oiqpgnrzn8/52gz9Uy3dcJt2ZDY9g5iIDKFCEa
	lmbZ179VvLN6SoWsYuv+ZMmNHX2io/0vnF4vjL0qJP5Y8lguvDx/IKHWnUqMD4Qc5yMM+YRzOll
	lbWz1Z0/iRXL3xm5+PH53wTrLuUhnq0WbMJymZq53Zn6tRByqp9U1uOUeNsaQ/XhAaZhPhjf68s
	gHCpcC1eUpONecKS9JIHrd8OHq4obfro/PChLKgIyS/9KmikvK5MkuvnK6wxh2V1ilo9ezatVe0
	w5H42J+8Z0hj3QA5K21So+/ywcIG9RsIi5oY8YGU5IG8Po+Jo+9lTbYDTBjjP+5zYYXmT9leKoz
	d18tLOTlJ/jBShfrQRzkvEn4LIw2ZDmWxxl99Bkc54kzfHtp+s57BpIaIEJf607gWLlm3D1LzNl
	J6ptn+QH/JuIcZGHkCDUJtz/XkhJGm0lSCpkBrhx3DkkStzA2ljFxtKsNRXlbEvhYBllt1P6RKE
	ug=
X-Received: by 2002:a05:6830:719b:b0:864:52bf:5824 with SMTP id 46e09a7af769-8661cccd773mr295793a34.30.1797379429008;
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:13 -0700
Subject: [PATCH v5 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-14-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and drop the lock between channels.
Skip active transfers. For an idle channel, try the current owner's
next transfer before assigning the channel to the first waiter. Keep
the lock across that decision and descriptor programming.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 94 +++++++++++++++++++++++--------------------------
 1 file changed, 45 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 863dbe93a211..97697f9e613d 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -534,67 +534,60 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
+	lockdep_assert_held(&sdev->lock);
+
+	if (pchan->desc)
 		return;
-	}
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
-
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	if (list_empty(&sdev->pending))
+		return;
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i;
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+	for (i = 0; i < sdev->num_pchans; i++) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
+		sun6i_dma_service_pchan(sdev, &sdev->pchans[i]);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -605,6 +598,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -632,6 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -639,9 +634,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0

