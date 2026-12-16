Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379433;
	b=EoibaFWtvaAiqKmBWbVb8ds0FxUlqLLbCsSG2SHDNczPlSb5+e9OCm+8zoRumvORUemS
	 KOKSxIHod5DR9WrrqtyHQ3vSWGB4/4NJJrKKhLSmEW+OEQhjnI0Q0yxyZ09iYIsAIM8G2
	 LmW5iBdKfpt6vbzY9LUg9om1LL7XEBPiE+94Kpe+dAvCnLbdT4uiPn+lFyjNHkPBdXu7O
	 unJ7QIqv8HnwaTpDEzUThbABCpx4lEW+913lXsPMA0p5Bqm+sEdD/fL0YBhsEBnZ/+DcY
	 VEjPjCtyUE/SRxm/RAf9dTJBd6/FvkqdD98BnsbqcV4kSqdbCR788Dmqc4j6gccDUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
	b=uj9JT2dtygHLqkXJJuCHjh5amYLt7kFPW3z+TpXfi5PZEAW+IIMa74PY2Ho12KT//9TO
	 Ch2kA7jP1ruNBLh8v7c69XQDDELp3euX57uS9K8+xRfkwsGlWWHchQZjV77qnFp7Fg+/9
	 6EluaLrI+MQ28IPch9ZavIe5tPoy44J7lK4r3e4quCkl6TJUBPPNVjvGcADiIrOD9Gh9v
	 enakLdo7Q9qP0PIwMQV/ryjJw4g2tBa6LStKc03KNd6bRMepyCi7cXjdpEc3EIYiP16mL
	 O6z6a4OZGeOZTViS56Ev0LaYFUTkfrLG04eiD27svg7XgvywtDxkaujbzm8YqryA5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhSR+S5q;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DE060A3835
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DE060A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhSR+S5q
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-844a8bf7e25so774805a34.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379431; x=1797984231; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=uhSR+S5q812tBpPN4KognJGbYPPWcpfTeZ4drVGRfhiljVtoNXHO4i1uaFoIntCrdn
         FODxGpbmpOKGViueIMFLOPI6kBGAg197znSmtslHcprXafDqOMuqRNNco0iyLkyaTEy6
         qmkKySgn5aco0c9AchXpWXQg5PI4UWka3aWV9YDuVIz7GT2YqypJ9xdAJ4dzbfMeoc4H
         l3a53qxIXbvBSBsPOjAFjaEvLsfNreRYHxRYsFZAOeoxowbj8koRlZ694AcmR0TRnIJ8
         nKK8f9Z0PDO8E3ebOaqTLRD/I7nj/xghWcn+lPaZypjMRgSNTGg/V2kJVmbSQPKS0Fy5
         4g7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379431; x=1797984231;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=i6CfSPVs4bR0oYFyhx5UN2Tk/lAfwDmkGx0851agr3rIvWf3S/Qeo2HXpmCdipZ5p3
         WtA4HmjBaTcX5G7y8mD4oYQdzEa/kA0Q7Sl3Rz4YB8E15LehojFCDtYZW3QeEM2gsjlv
         cfhqw0wP02L5SFxsSj3HF0sYKOyuNxwtDadbSEqQZDXzn6CcFC143R+UDnRKhOvjMGDE
         Cee9hBTHPWBbwtH0B80fXKQ2W6PkW446/WQ0PXd5JEu03psakpps5/NLq73HLi1OSXXS
         SdJrwEGiVHagRmDz7BcWOFhC+2m8t1IG76HG3B+Q5bcoIhTzmuUBDrOwCVsGqpupSI5R
         ujOQ==
X-Forwarded-Encrypted: i=1; AL+hErEwtXF01JDk+X764dicV+0z7riSGMYdnMtXEGXtouQd5hupmTiiEddkSz0jgUy/LAr/0GDCiJ5aAs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj/ZWVvj/W/uSSNj9n4y3jItCAC1BBUZHTfVUNTnv8KaDKMY7f
	u5l5gewy0mnkGlvBllvQD6bFuv+sjbI/7iXnKIbGGmkIYynll68fc4DK
X-Gm-Gg: AZFdTZcwi5rOnH5hM/KZ96vE27b/Txfp5+Q1DY1cIaCrci3JFfHijIqdKrKdJfjs4j2
	X58l8RZTDBqIM+H9cd2X0lPJaQjctK0ziv1YlMkaVpXFLdDENLWCKUe09pw4wjkN+qbbu16ZWRh
	CB/oAnLu0+PirU+OmZqWQJn9KpV5n8m2b8sfJ2iWzoOqIxZt315J9mu6mc7yVF9kVwDCSGKJ0A3
	5meU9whLXLkmnBekfthb9l1WEnD42Lg1t2KqdT+CtktrpFdgbqOBVzMz+GWcTLlMEVFvtUBGtWP
	AsA1u7d06nb1HC+x0/5nzjOEJ7KAn1SxS6eT/BJ0TtUN/H55jLrGBe5yOJjSsyHwCJh8EqQ218M
	KxL6nzN2oIVmwpDjiz/cUETgbV9zOo2vgJU2E7XXwAL/MlaSGCZ1Narx5N3KsRlKVs4keyVAHVu
	UC9hE4iU4Zai9P8cCfnUC+TTE5+3doNUX1w3cwdEjVl2QT/TVXhrLI+GfOC6/SKfr99NhXly8Ut
	CK3Q5KksDxwFcicPuVDpFamqTjieXrSh53TYYgEJDOOAasWrsqctgnfQuf83quLQcAm42BTrrwi
	ptiwgJ6jZib6xo5xbjUvOVSeHccoaebTcAXhzXRonXupDDpMBlQ/FNstEZ5cBN8u++Sa0v+mP3y
	eggBSMaDl1tgAfT8bj1RmnU9CTkJdzPzPrPuDhvfpaWNp6fsXADjLMQLbByMboIU5c9CnnanOCq
	hL3lEFl6QVzRz2wift9yjOMzQjtmHYIoFVv3VV8iPWhsD2Dujb6hFyGKC47XJILAl9XXWo1qVAH
	fc=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24c8 with SMTP id 46e09a7af769-866196e6738mr1195704a34.14.1797379431254;
        Tue, 15 Dec 2026 16:03:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:15 -0700
Subject: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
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

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 0f71bba0cc4a..bac82b2bc527 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0

