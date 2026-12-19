Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679938;
	b=pEKpF0mgzUkSxZPdfPmDm7zmFAMVkkKYDMFg0eto406G80S700s6wfavc6sXjB31hp7u
	 7vtx1gdu/8/lo7bMsyb6/dZDP688djteA/Zu6z8xrOLJzL4PttiNMVbwdE6tDOVGSNX/m
	 ylfgG/oWhF4LfiK3WxXVfAE+zNkSIq/OvO2D/cAjGYCLqP3cG+ZljY0KVdwi0qX68GJNG
	 3MVN3JiXyccZC2y6FwVtvDw8xzpXU/1m+17PWu2C2c9LA7vwoXsDfUjiAm//10KjEvxHJ
	 hPxS+Qyu/sXC3jzoBvd8MAywdTB3MTlgAp1TfMiPxI2ovyZbnogH+TjWjFmlP2f7+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679938;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tRiYUENmuH3MOfnGK/gR9ln/H1tQ9JRzbZ8ZCDzWKnk=;
	b=ialQyMe1liy83XXPLLno+I0Pwqj7T8FESEsrAxE3E+NjZQ2QpvtsG0KeUEA6u92lPPwQ
	 AFFDnfD9kKMp2bUTgLJEc+G4JCWTTa7KweX0i8sNpohst0y/ciIF5F2c/wzIrwm8+U/nF
	 YcnA8p1Es8y5hJFp578r8XPUcE3H5QCTOvDaYUBwshg1HqPZFXHSDXN/r5oC2bLVmUCTu
	 VLj8ZUADI958wLRag+0MhxLjozOlo/9snZFbOlOVlzmERcRqT6GLnuP7CuXWWXxa2QLvy
	 w0jojsRjK8yO+zwx5WnjCy3sq2TOP0VU4Dr3btqPeI3QSwkgs2ShRsuW83Mj0dn4/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b4FDLgB9;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90722606A332;
	Sat, 19 Dec 2026 11:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90722606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b4FDLgB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680052;
	bh=tRiYUENmuH3MOfnGK/gR9ln/H1tQ9JRzbZ8ZCDzWKnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b4FDLgB9FBjWqv2ZBQpV0mSa5xLxzkpZQpepG790vPlzls8ZOdkM9ePRVVC/3T3XQ
	 suLFHvveBZsZtOXdG8qv0EXeCU8DmD85+Yk4mo3L6dvd4cq2gr/vJv5mDYAKd8i4Lo
	 04fMl8rVKP5ewCo637rT+oK4prPe8ED4DyTQvFl1E+D6CGYOVNXvYW1b9l3KaFekXN
	 MWDz1ipcwKruAr2b5HXa4nSQckCRUsIgn+fZMGl4Jf7Loy4zOhwSz9zjn2ixHyqUCP
	 VvwWuHuJlM+Tg7umZvo2JkYZBojhhp6WkwxbWCOJwPFU9mM1zlXydz2ZvQ0ZI4KJG9
	 JpMFVUxta+zxA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 06/15] dmaengine: virt-dma: Add an opt-in queued descriptor lookup
Date: Sat, 19 Dec 2026 19:31:03 +0800
Message-ID: <20261219113112.2900649-7-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

A submitted DMA-350 descriptor already has a cookie before issue_pending()
moves it to the issued list. Its status query needs the queued length.

Keep the issued-only semantics of vchan_find_desc(): existing callers may
inspect active hardware or dereference an active descriptor after a match.
Provide a separate shared queued lookup and opt DMA-350 into it.

Link: https://lore.kernel.org/all/sashiko-outbox-268391@kernel.org/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 13 ++++++++-----
 drivers/dma/virt-dma.c   | 24 ++++++++++++++++++++++++
 drivers/dma/virt-dma.h   |  2 ++
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 4c9ddfe0ddfe529277fae78292e0fee440aa7061..fff457997b866a2bb556eed7e405605458d49678 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -420,11 +420,14 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
 			dch->residue = d350_get_residue(dch);
 		residue = dch->residue;
-	} else if ((vd = vchan_find_desc(&dch->vc, cookie))) {
-		residue = d350_desc_bytes(to_d350_desc(vd));
-	} else if (status == DMA_IN_PROGRESS) {
-		/* Somebody else terminated it? */
-		status = DMA_ERROR;
+	} else {
+		vd = vchan_find_queued_desc(&dch->vc, cookie);
+		if (vd) {
+			residue = d350_desc_bytes(to_d350_desc(vd));
+		} else if (status == DMA_IN_PROGRESS) {
+			/* Somebody else terminated it? */
+			status = DMA_ERROR;
+		}
 	}
 	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
diff --git a/drivers/dma/virt-dma.c b/drivers/dma/virt-dma.c
index 7961172a780dd0f84893db1e4cd5982ee5a85278..6de6aaf821f24bcf4cf342e5186cc845049dcf13 100644
--- a/drivers/dma/virt-dma.c
+++ b/drivers/dma/virt-dma.c
@@ -76,6 +76,30 @@ struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *vc,
 }
 EXPORT_SYMBOL_GPL(vchan_find_desc);
 
+/**
+ * vchan_find_queued_desc - find an issued or submitted cookie
+ * @vc: virtual channel, with vc->lock held
+ * @cookie: cookie to find
+ *
+ * Unlike vchan_find_desc(), this also returns work not yet issued. Callers
+ * must not assume a returned descriptor has active hardware state.
+ */
+struct virt_dma_desc *vchan_find_queued_desc(struct virt_dma_chan *vc,
+					     dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd = vchan_find_desc(vc, cookie);
+
+	if (vd)
+		return vd;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return vd;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(vchan_find_queued_desc);
+
 /*
  * This tasklet handles the completion of a DMA descriptor by
  * calling its callback and freeing it.
diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30cb3ef4485cb246868b3dfc305cdf..472f8494397a29b53102b136d114f3c3d58817b2 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -47,6 +47,8 @@ static inline struct device *vchan_chan_dev(struct virt_dma_chan *vc)
 }
 
 void vchan_dma_desc_free_list(struct virt_dma_chan *vc, struct list_head *head);
+struct virt_dma_desc *vchan_find_queued_desc(struct virt_dma_chan *vc,
+					     dma_cookie_t cookie);
 void vchan_init(struct virt_dma_chan *vc, struct dma_device *dmadev);
 struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *, dma_cookie_t);
 extern dma_cookie_t vchan_tx_submit(struct dma_async_tx_descriptor *);
-- 
2.54.0

