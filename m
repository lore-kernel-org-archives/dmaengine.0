Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=WnDdeA2DE8kbRh1t12GA4IVMMQEfC4VX3+VV0fqBoq0LhG9Ty4r1eJj2NQ7/5Us767Wk
	 CmOI3vud47wEZZCNo1mnUfgp5bXNtq0CcK9MxbZHaap2wqkKQm0Ffb7r92bOx2AGLSeU4
	 DDzXG0krOQ79cYejKw+/n1ILu0RZbhGCD3iWuF1Y7F7B80uST/l+az5mU9SbWatpj4SBq
	 Q3m/4Oh9jpJtPOIqfbUyazoOwV+2+cvs5aKKItMydqK1VXB5KKhtZZG9qZhqCQ1oAxvpy
	 Tml58bi78ZbSLgyNQVGlZfUoFGAgjGMujfRa78gBQ9bVI7WGQjrj/ivAsvrN2sDpZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SLeqQhoG7HTV9fQuRqjCb618kU7y+gFHno2lCJHAX6U=;
	b=ix1mekz0IJ2i+G60M2WvTNQ0UupievYunS80zmD5S+pPrbwdkm6FPIdjXFByu3NmQOww
	 2mDc9dPvV/iHJypuWp+lEJBaBuFoKHXYDe8TqbQUQHZb/b9iTYHlDbbB6ExBL8VzwXsRj
	 GtBamzFGegXEch6QyhpYVYknTaMYeTJAKbRt6d5eYWaPUjLLcsSkEd01BZOW15yH9n5MI
	 5s0hdRvwfhi4U2/BUFbLifPbZuF+EglzIaO3rY6BikQ1j/KAP+m/U5p4uWlfdAIc7QL9A
	 whUi87hPXxRw/1N2F8BE8yfmWe2KAhMu3PCYvKiQJioBlEEBL8IMPFJmDy2uq1CnjfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=DK4Sk8F3;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAAB606A6B6;
	Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAAB606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=DK4Sk8F3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245919;
	bh=SLeqQhoG7HTV9fQuRqjCb618kU7y+gFHno2lCJHAX6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DK4Sk8F3HO8Sq2vcycbekHaLvt13PQQnUsHdfIlIiYEe2SXkdaphuvbl03ck8MO1/
	 6HGS+eeKvPPLfGu6kOaFdn9N6hFOesjHDl0+ZbErFTkIYJ4UTPUfTrGqzraOxABjyM
	 10okxmc5yXLM9LfrZTuhVDIUO/F50QjAgQ1J5/ozMxJwQlf58Loor9qqyAVqh73WNw
	 JOqi9ZHZBIwaayk0le6yQBrJXGRHgYBxmtwx4DMSfirTz841eFz+80IeAVccCi1Gkr
	 9s1x3WmGtYva0ccX/GjN107KYpqw/moHLaHPa+F/cqQJ1aRbQ9d3wDeqSDZxVSQdeE
	 Aad0hNNugJVeQ==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 06/15] dmaengine: virt-dma: Find submitted descriptors by cookie
Date: Mon, 14 Dec 2026 18:56:23 +0800
Message-ID: <20261214105632.1938335-7-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

From: Jelly Jia <Jelly.Jia@cixtech.com>

Submitted descriptors have a valid cookie before issue_pending() moves
them to the issued list. Searching only issued work makes drivers miss
queued transactions when reporting their status.

Search both queues in the common helper rather than duplicating the
submitted-queue lookup in individual drivers.

Fixes: fe045874aaf4 ("dmaengine: virt-dma: vchan_find_desc()")
Link: https://lore.kernel.org/axMSOE878y14TYUM@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/virt-dma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/virt-dma.c b/drivers/dma/virt-dma.c
index 7961172a780d..05a32a907958 100644
--- a/drivers/dma/virt-dma.c
+++ b/drivers/dma/virt-dma.c
@@ -72,6 +72,10 @@ struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *vc,
 		if (vd->tx.cookie == cookie)
 			return vd;
 
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return vd;
+
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(vchan_find_desc);
-- 
2.54.0

