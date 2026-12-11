Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980647;
	b=KZ8vIOr6ms9jWIVF4LOtVr1h/n5erseVN7sUXK3xeqdCbAyAAv2e5LNiMxvkRr9Cd5fL
	 LcF1N5pusKd3qfkw2KTgyowAzI2KfRHHmHiSjCHiZfmGk27KVWWSbU99egeCWJ0xUynFS
	 wuEfAUo8RfO4AZE/0BbY2SvqT6zBq3WPt/5OytauEd68gX9R4DoblB2ydEImVRetnWdwT
	 N5RZwQKyvSJpX9QOTs1QC3VT0+TVHC4YX+pGKNhG6wfgFnh8QW+b7Hrjkvl9F+G4Br7dj
	 54g+/++t9raTultYLtr7wzKLrcBmVR4/ylNtalKSyj4Q3FZtBqSWZEfvGQTgpgJg8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980647;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=owG6ytAn2Mwqf6gABhfPj5MNH5NZPJCG41UrmYayRY4=;
	b=XrJCGDjX7plpS5q1U6t94hAxnNkzZgHppmbdJF6TVDZs2BC1VOKm7DNPLFn4gnXh7Yc2
	 nvpvhniiJ7/u+t/SHDk8egPqoEzQex8+SAuMVxZqw9v7TnpxwPHZxbSmc2GMrS/UcNVyh
	 8w3yaAvwsWQQ3Oi0+YSQOQuKqSK1vL6kZ3LrlnKO8shGCrRiXSBTKJZeYzQx4SEmOUOLr
	 unn7/9GS6j6rVQBI/kBkppPY80uLHZ1Fl4plyw+gh00aS9K77CNlctb3sFVnp5gIwkB5s
	 hzVDZwvoi9VE9n7iNGhiY6qbCelP11PZo2sht0e0GWTQNCiDg3WJpQGFAbTChHFT0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="XwK/JEwB";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D12606A680;
	Fri, 11 Dec 2026 09:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D12606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=XwK/JEwB
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70963b231;
	Fri, 11 Dec 2026 17:17:23 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmaengine: ae4dma: initialize queue state before requesting IRQs
Date: Fri, 11 Dec 2026 17:17:21 +0800
Message-ID: <20261211091722.553790-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2646496fa03a1kunme68b5ba2cf6dd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGksYVkNCTx1CHx9OT0odS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XwK/JEwBHjEqLvt3QQun1bM5ezLFZA568aTO+W86aj2FEu6xwD/YFffxl8TMxSjd0fNYrf9MbviQ35wrybL79ZOnH+IK+4ddsM60GdPmOxByQcwqu0NW/XPeo9/3sbnwnia4oi1jjmG6j0lvwFIH3bL29D7Cx6Vp+U4Y9QQiO30=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=owG6ytAn2Mwqf6gABhfPj5MNH5NZPJCG41UrmYayRY4=;
	h=date:mime-version:subject:message-id:from;

ae4_core_init() requests each queue interrupt before the per-queue wait
queue, command list and completion are initialized. request_irq() starts
the line, and ae4_core_irq_handler() unconditionally calls
wake_up(&ae4cmd_q->q_w), so an interrupt delivered in that window walks a
zero-initialized wait queue head and dereferences a NULL entry in hardirq
context.

The controller is not reset and its interrupts are not masked before the
requests either, so stale status left by kexec or by a previous user of
the engine reaches the handler immediately.

Initialize the queue state before the interrupt is published.

The crash seen when the injected interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
 Read of size 8 at addr 0000000000000000 by task sh/304
 Call Trace:
  <IRQ>
  __wake_up_common+0x62/0x110
  __wake_up+0x36/0x60
  ae4_core_irq_handler+0x99/0xb0 [ae4dma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_edge_irq+0x1a1/0x360
  </IRQ>

Fixes: 90a30e268d9bd29dac63fece0509f9f8d4835d57 ("dmaengine: ae4dma: Add AMD ae4dma controller driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/amd/ae4dma/ae4dma-dev.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
out-of-tree and bound to a QEMU edu PCI device through driver_override;
the MSI vector was injected in the window after devm_request_irq().
Before the patch the guest reports "BUG: KASAN: null-ptr-deref in
__wake_up_common+0x62/0x110" with ae4_core_irq_handler() on the stack
(3/3 runs); with the patch the same injection produces no splat. Builds
with W=1 and default options are warning-free.


diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma/ae4dma-dev.c
index 8de3bef41b58..6cf266280805 100644
--- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
+++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
@@ -106,6 +106,10 @@ int ae4_core_init(struct ae4_device *ae4)
 
 		cmd_q->reg_control = pt->io_regs + ((i + 1) * AE4_Q_SZ);
 
+		INIT_LIST_HEAD(&ae4cmd_q->cmd);
+		init_waitqueue_head(&ae4cmd_q->q_w);
+		init_completion(&ae4cmd_q->cmp);
+
 		ret = devm_request_irq(dev, ae4->ae4_irq[i], ae4_core_irq_handler, 0,
 				       dev_name(pt->dev), ae4cmd_q);
 		if (ret)
@@ -133,9 +137,6 @@ int ae4_core_init(struct ae4_device *ae4)
 		writel(lower_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_L_OFF);
 		writel(upper_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_H_OFF);
 
-		INIT_LIST_HEAD(&ae4cmd_q->cmd);
-		init_waitqueue_head(&ae4cmd_q->q_w);
-
 		ae4cmd_q->pws = alloc_ordered_workqueue("ae4dma_%d", WQ_MEM_RECLAIM, ae4cmd_q->id);
 		if (!ae4cmd_q->pws) {
 			ae4_destroy_work(ae4);
@@ -143,8 +144,6 @@ int ae4_core_init(struct ae4_device *ae4)
 		}
 		INIT_DELAYED_WORK(&ae4cmd_q->p_work, ae4_pending_work);
 		queue_delayed_work(ae4cmd_q->pws, &ae4cmd_q->p_work,  usecs_to_jiffies(100));
-
-		init_completion(&ae4cmd_q->cmp);
 	}
 
 	ret = pt_dmaengine_register(pt);
-- 
2.43.0

