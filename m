Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.193.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749643;
	b=oZEDPQ13tWjDo4tpIhIgVPSc+qTUWAdfxTW5ljvoEOj4+Y1L0PYo6KPzj0RNsTxplVz4
	 cOps9RaB+VJcrVJvZAKDPklEcN2Le/qFTik8//YxCfEV79vQ3bCbB9YgGGm/a3YWuGi7C
	 Kuyv4eXDBxsBZWoCTgFP5DUcqg+deoeC0NbbPjDlKUmQ0J5b09rDYRFh9WNM5yPxoKX/K
	 lFqGZjTjhevnf1DHkqZGZG6ZYv2lD0by1jvrKFeLGBU2XFL7uahOzjHTAywZCnN5JPEb1
	 +vaNMJr3lSjFv+oVvkvCcJNpUG6jhHcazm93wxdiu2K3QcRuXOR42evQmNzPUNRJ4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749643;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=l9ncIDxFgE4L0Pgewx5KwJljwi6iPMtp8a2kRntanDE=;
	b=NcmOv+3NNmIn0mIZS+SMqfB74LLtU9wtDQSOMnIDJTjgw3MPAuiGd4GRezJV+Y8UA+6T
	 LRdQo0bNvONkbhteCAStlQ5+S/dZuIUCXxvTChl7hQo+LH8YBeDmMk4dVeBeym5Ac/z0x
	 Mypc/JLcZteZAryCIOAeCwzvNfIkIKgtqs77s2vzGE/Jb16pLId4Eg6ljem1a5rStC58E
	 RvRL2+YQUumPHnbL5LUwHZq2pHBVvY7DVWaNj0xQjz06BPc1WczmTiLnXhwU0L3eCkqCt
	 19hg77d+1Z89TU33dV2ZoNpEl6+sKfqEjHhuCLrehenknptv1DyqNZiVtm3O2ttpbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auroraos.dev;
	spf=pass smtp.mailfrom=auroraos.dev;
	arc=none smtp.remote-ip=95.181.193.9
Received: from mail.auroraos.dev (unknown [95.181.193.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89901606A31F
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 20:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89901606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auroraos.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auroraos.dev
Received: from wasted (91.79.45.254) by exch16.corp.auroraos.dev
 (10.189.209.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1847.3; Thu, 31 Dec
 2026 23:40:30 +0300
From: Sergey Shtylyov <s.shtylyov@auroraos.dev>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	<dmaengine@vger.kernel.org>
CC: Sergey Shtylyov <s.shtylyov@auroraos.dev>
Subject: [PATCH] dmaengine: pl330: clean up *enum* type usage in pl330_config_write()
Date: Thu, 31 Dec 2026 23:39:51 +0300
Message-ID: <20261231203952.41431-1-s.shtylyov@auroraos.dev>
X-Mailer: git-send-email 2.56.1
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
Content-Type: text/plain
X-ClientProxiedBy: exch16.corp.auroraos.dev (10.189.209.38) To
 exch16.corp.auroraos.dev (10.189.209.38)

dma_slave_config::{src,dst}_addr_width fields have *enum* type that is
not isomorphic with the boolean type, yet they are used as the boolean
expressions by the *if* statements in pl330_config_write(). Explicitly
compare them with DMA_SLAVE_BUSWIDTH_UNDEFINED (0) instead...

Found by Linux Verification Center (linuxtesting.org) with the Svace
static analysis tool.

Signed-off-by: Sergey Shtylyov <s.shtylyov@auroraos.dev>

---
The patch is against the next branch of Vinod Koul's dmaengine.git repo...

 drivers/dma/pl330.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/pl330.c b/drivers/dma/pl330.c
index c2d0b473b8f4..7a5ae4e3bcb3 100644
--- a/drivers/dma/pl330.c
+++ b/drivers/dma/pl330.c
@@ -2249,14 +2249,14 @@ static int pl330_config_write(struct dma_chan *chan,
 	if (direction == DMA_MEM_TO_DEV) {
 		if (slave_config->dst_addr)
 			pch->fifo_addr = slave_config->dst_addr;
-		if (slave_config->dst_addr_width)
+		if (slave_config->dst_addr_width != DMA_SLAVE_BUSWIDTH_UNDEFINED)
 			pch->burst_sz = __ffs(slave_config->dst_addr_width);
 		pch->burst_len = fixup_burst_len(slave_config->dst_maxburst,
 			pch->dmac->quirks);
 	} else if (direction == DMA_DEV_TO_MEM) {
 		if (slave_config->src_addr)
 			pch->fifo_addr = slave_config->src_addr;
-		if (slave_config->src_addr_width)
+		if (slave_config->src_addr_width != DMA_SLAVE_BUSWIDTH_UNDEFINED)
 			pch->burst_sz = __ffs(slave_config->src_addr_width);
 		pch->burst_len = fixup_burst_len(slave_config->src_maxburst,
 			pch->dmac->quirks);
-- 
2.56.1
