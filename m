Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556783;
	b=Y/bO7lQvvHoCZsjFglRurVlfx3/bzI2otK0YlKXLd+EhH9q9wIWSqVj8t9rj8Lv6HNhq
	 rNETvYnoGqINXr7rJXY0qjjeVel48ze/MRKqF0Qp4QNSuTs+hLqr0PbGIUQ9hMV3Bgm5U
	 jMxbQ1eeeZqUY9ub7Pk8OV1+tPNWMUqyy+4pTL1v2FAK9fpExfn8VZC44035goeY211x7
	 SLMvQpftGaceKPKWgX5tZhyCNQvubzu4hSbpV5qrDndVyf2ilZGGZAXmHm6423L1W0wxp
	 28xxXHT4o4JP7Lpyfe0bI7ugoB0eM5YxUPCMvQ5rTesbj6JAN9ABuwe7hpT2Dd14uPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
	b=gdHaFj9lRa2FFA4cSgSks2gU4i0Q4wl/RbFgrgc/xuy08jBooHueynbKdrbob9j7ThHh
	 lk0DW+gm2C8bIPxxmx2bK01Q4nIFAcN4AtNqnnWoA38drTKcfQ+lb9DwwAUPlIWMBKpPo
	 FnRFRVSpiMZlvDvrLjdtCueoE1/NSZ5rHJ8rxhIM2v2YAM5693DlKo6MemnkbLLLvLUmD
	 oHdo3nXXe4dpTMKNPBzD45IryERVusGwNn1z62f+Cc5kDDW3w888lXCdw5sRttIRs0uxM
	 L/kNGar1ilUt0UP5oxN/a6yNb2RtK5TKQuAEOqNDGPCDeB5N4POjJnK3BH/nCv77K5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btxTRivQ;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027A1606A68A
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027A1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btxTRivQ
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3898514a91.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556782; x=1799161582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=btxTRivQLC/2rDeJ5QzaDzWaS31B7EquJjWrRimFfIplJNGOssiINBfrncAzCVCBmU
         YZJFo36U3O9SD5cArOeJon2wOgKusQ6veGF2uIhZS73h6nG7Zmc7gI3Dypy8dgdd0I1A
         jFqlYqHHNMvoIfohjaL/Bken7N127gEtUWjYFuRzs7sv7KO0feQtVhWwhEOZGXi8xjVh
         Pofw4zsUVuLvi9Y8SVjqvo9qfhiXChs3+0SKqYoxa8r3pf8i4vIl118z2Qrg64mB5Pyr
         kJ348PXKMPLm/wgOwR+L73H1Nakl5yxSE0Bx5nfrWoIZveqqlnttoHvDdwDAvOzTHHrq
         +jMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556782; x=1799161582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=xInz98HqyU7TebvBh1IrUKjyFn54NqwEixrAMV6IUuukZ2B6HP4UKrODIdVL6CXr0K
         GOmVbuLJcLOSsbqUcXJXWyevE07QGcJxAijmUOSHQKFb3EBxYAhvWh1HCeNsOLfp/lRj
         ux8mo3kiwl5d4SAsqXfOmpto3ULliVnyWwW/G2q6vT9vSvnU8HJlqQcrNB9L8C55lu5m
         RukKEblT9fU2A3GiqUzHPZkDeCkwHpBdnpZUMrIJ/zkxu1i7YLGBXjWa1bSQc4z5UrLp
         ZtgaTXdzxi7aBNTrToENyWPuO06EFwB6lQqOMYwdiHjBM4pgq1YqHtp0SbWibzCw4j/u
         hVmQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Tm+KBMxC3gtvOnf1/lEH8N+g6hllQeubVyUqiTsytQa2kkIO9IsQRgmDXGJr5+YywT3ZMGMOt7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPUuSj3sTokdXnuySLxn0VDk80KcW7TVAOS9obGAGB5kN7oVns
	pJewrqx0GXTMnzuRyCCzWGDyFY4tS9MdAh424wZsOlEoKpJLU4aPrnzb
X-Gm-Gg: AZFdTZdpoJG8hWC++jd+qi9BVErT/XoVjUiXKqeHhDdx4J5upd452qUTEzP+DyuWJl3
	Jejt8r7l0WfRYzS16NChBOwZwPz+My6czUYt+0Rf7PIK6NRQ2/tpvsTXBr1dYPTzgovcFoVn8Wj
	J+CSC4OAQi2mpavgQSK0BY++3tJsUJL2z2V7ZDkAXecSJFkD+F64H4qUEZo7o1ZLQBCaQqzJz1v
	CmFWYjPZETLtxaRY7+YTXsUSGLCkFnwcEBXxK5SCIr/6B7ND4zFvtE6sekckbxE0iGShBOBTZJ/
	6JEMcDgXsYBqK8aSFH910MQdnplF8931gBYmnR8hoBRLjldFiAsmj0fYKbW5iC236sW47ut/KT6
	WeTt/GNM6zolkGT943Q4Y99QY6QOGuy9gQ6BbaZjEY+Ls4lj1G9ZlKaUa2h8YWytV6AXPC0FOnK
	lQ/6jPCmGMKKA4QAKZeRIKxGDpnvXJhdCxOa4+ohe7BHPAGexuWwYJAqAa0yYwL4cnvkCHgqC4N
	94ZX/cy0qdnxyuk0teFfVUOKOlZ0xsJhwV2M5FeWdH2m1jL2aQqo/r6DWkyUsi+uPisfnN5mhvl
	n1JlodKbc+2dk3KL1ULAa83kJCbEN4pGxV6aOsBAQl1AtqdGhgY=
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr13390749a91.10.1798556782288;
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:22 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 21/29] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue, 29 Dec 2026 07:03:53 -0800
Message-ID: <ed0f4b7bb12ef7bada8b72f27177563b8e415810.1798555165.git.allen.lkml@gmail.com>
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

virt-dma now dispatches completion callbacks through per-channel BH
work. Cancel that work when removing a channel, while retaining the
driver's separate error-handling tasklet.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/xilinx_dpdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/xilinx/xilinx_dpdma.c b/drivers/dma/xilinx/xilinx_dpdma.c
index d9a3542c4531c..7e147ea11368d 100644
--- a/drivers/dma/xilinx/xilinx_dpdma.c
+++ b/drivers/dma/xilinx/xilinx_dpdma.c
@@ -1685,6 +1685,7 @@ static void xilinx_dpdma_chan_remove(struct xilinx_dpdma_chan *chan)
 		return;
 
 	tasklet_kill(&chan->err_task);
+	dmaengine_kill_bh(&chan->vchan.chan);
 	list_del(&chan->vchan.chan.device_node);
 }
 
-- 
2.43.0

