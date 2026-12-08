Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743351;
	b=RHi8kt5OA7rvJge0ZRHE0vHLIwDT1dP3U04AK7V0bEc6N3JXVaU98QzMXLfDHeZ955wV
	 RkPtiqACWeBOEFiLIenHR6u+UuwaexBN1Pr2yt3wIRlN56ZWJDKPktpjIEvqSoQBCtWBa
	 ye7b82PT/hTpD4N3dkZwnwz5uYLpZxxd0+msQ4FMyglhbuoNXSkz2//4acgNXWnRiWx3A
	 DxCFm4AroR0rFgs0im7scNNqx8mRRLxKGwT4VrftE1YHpeBkqplXe8gI96v34638tYhTJ
	 gqmj2NQ5psKhj/1A15rOIbMepq5khDBDU3BzeOMKSmrDbHBYoZUJSZcM2/PHneeiVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
	b=u4jOKrLfSGAHlrmIbQZ3ja6JGpIhoYMJrPBV1O/LTig8l/H93NBI/8marBqVr6UW7yzv
	 ZbpDNxhML58GSt0sv6sUbir77LEHxhmv4QKRLEPVNkrTWLhQzSSqz/SjE1BSWQyL2ucJp
	 QHABUaTdXQpXtX3zn3YzyYTzQEogOfN559cIDJcNGsTPjaHY/rhTIdyVkjeDTRK96onzZ
	 XiA0d1rjk3uwm0z9JoSbpIekSlQ0XGhVrz5ycGnQi0EtHy0MeQS7h4FhV4VgBpQQypTi1
	 ulw/L6s1rVWEe2aGo48ebajBtxfib1oWAIf2yuprLgjrkzcA/iScWg+Q2CswFr2sWEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw00sheE;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989F3606A6B9
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989F3606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw00sheE
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso813616a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743351; x=1797348151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=cw00sheE9jQ+szrAwZohj+9KXtKom0+/7qaPtpUeo93pYHOfUV63ECTNncKPP6BPP4
         l9kB31+wdfmb08QqqeKkPA3HWI4emo1UlqeAoET4Oemc1Ljwde8i1ROhFD/ZqwEAtpHk
         YDFK8uZhDL3qMTy8ExN3WpU23D/ZvXL0ZMQENZkiVvWGHBvXNo5o8qEF+iqGpLd6DreA
         GxIigubCIYHVAWr39iD+iyAHsNvXGDqBuALRGunOynPtrju13J1GB7/l8DUNlCsUkrZY
         dVW/fSag/9iOWrnUll7rgFGnjaHBmotwSxg2RoR5ThwGe/THFYCAS+saTKmmY3pxpA3x
         cPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743351; x=1797348151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=Be2AcvPuVn06wLqAQNK6HSM5/9qXEWVIjb2q8PDvdFe5um+AIdw92kvipNiA7V9AlJ
         Mlw7pe97ZSwFU3mI5Vf0Gxp4JqX79GTpwGtCcqfc4o9FDD2epGaEQX5ezc4V8kkd7HQl
         FoNdkLUEk7W+sKFo4/v50YMBRHNDrmtYq99bmpPtOtQ3hUZV7dhnIpBtCmDMZH2icu1/
         1y35H+/0FkYPjLm5ppybSUkTdpiMYpIsnhMcM+FultlNAQSagBSD3ZGhqxRQ9LJrPPRR
         KA38yBCltSk6B9i3Hble8zFoXlsltlSytZKC05D4bnVsBtvujqku5ICDamhz1WWeMgoQ
         MAZA==
X-Forwarded-Encrypted: i=1; AL+hErH09A6Z+n1UebZbTzip0LvFbvG7anLPy93SeK62sOXGNuyFfmSVOQGuQdDeX/b64Z2nukiC5EGDkvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/h2WjXMTIjELdjzx/PUnt2/kKR4246w8TH1hUzHHxnHgl/1U4
	WktT5gSdjsvyKlnScNi2rJtUalCyRtWN2SCUK0+28JUd6/njxuKL/1Dw
X-Gm-Gg: AZFdTZccue/vwynPd8OZOKTJdBxOjQdIfTLCyxBBw7vYCqbP5Ye/b8XygYfbQLiLOJ1
	F/dPuUd67aSbiROwH/u4AYoCnDmXyrItFLlIdjl8W7cjjYJAcQ5QGGuxjSjqGIJG9ogogIfmwfz
	WoxORunlI7B8wAUgCoM+U4xBEibpoNiv67PDOfqsRftag5cTKj6F1Y45I4iOEH3PHklQK+OKs/g
	Sf7WHkl6M4Z2ynYYF0s7z/BvGdd8OPbIxjCOkIzfTCNFwNcwN7mb//XUOhpSHQKn6ccuDeo7jub
	Bhus+8x4bhEsR47+NdwBRFNCgppleDp1vfSFiYb/TT2Yi2b37/30gOkzGdQW4rcOHvjaCjTnow1
	8zkF7S/qvul/9yO3rECJyLbBpi1G7YwavRss4sVEPh88F674DASN20l/LJ/BweKpPg2DF1ntWr2
	VprJnGen5siOT+jJrARTtsaiiYfgIWU3/jftIuv+jSEUsod1FtcWwJ25BxXlYhAxaxyNrJ3/J6j
	sEyHOWcfRxPKLoB0e5Kgy9LIY/B1acnVyO37lFTS3fJIr81C5is79NDWewtP1UK7sYHni2dONz0
	rY+TqWHRJ7mrV0+qJt28ktb+rF36yWk=
X-Received: by 2002:a17:90b:4990:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b84bd0d7a9mr1723941a91.6.1796743350823;
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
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
Subject: [PATCH v5 21/30] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue,  8 Dec 2026 07:19:38 -0800
Message-ID: <47cb023253f47117ed6846fa793590c30671a18f.1796741956.git.allen.lkml@gmail.com>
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

