Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879387;
	b=0Kaa6+24k/mq0SKvFmkQC38VyOEtRpuuOtahOGS4l553DGTT4DxPqikQo9vlLNSLxorj
	 PXrFcY2ltRocfGF3HzFDYC5rfEKmj/TGos7K8p9zWchZYKwJwiInKvCZBZoZ3HmSc9uib
	 X+LiRQ5jODBLqeewfFBg6qgiRZS0U7glW53GDo3xBV1C4zHEnnV7U1CUxMR+bahyFFyO/
	 PBnWfNyBWFt6Bzw3CQaAjWMcOKiRR2A58UvttolV9eJlFX56d6DBsEGsIxyMuzXKsELqC
	 eEyLfA6/d60MYTkSSA2Yy2eoGZ8bJ+lHvXhTPJLVNoT9iU6ttt6giR2813PyUws5Qdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
	b=DZ4ibO9jV6ZdfrCldtC79xgGd6OvqGLnnjkY2+PIB1CV8E4jSiD61XKjLtCpZ1+QUwpF
	 NbifN/WguOn8YnW8KCeOTKWnNroWKuhcNsM1H2ZuNrnXWpdlKhMle1JVgCY3Vzk/KgxxL
	 Nl9f2Zhtx8MM5kyOeQtFvKPd6iaikCSNsDjP/0XT5JzM3HH7wVKqIXUi6PVldMWKmFuDJ
	 CQV+qnD50gKaCikUTQ1zIxoPsXXZ0gbpKIR3VCxBIOMOVxHeKhVC8zGmfOMq7ueDC3SxI
	 2Lppgb7jfFTQmEh9mEgznKVZpjsKNsfPzolSu8LMrwwJabMFlabSgmevmLVnHpZLNxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7P6+Ihn;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDDD606A31D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 05:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7P6+Ihn
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so174844a91.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 21:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879386; x=1797484186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
        b=K7P6+IhntntRYDP3f79RfvY43CJE+tWqUOJe0P7kqBy3D1YmJ1MTfEp9eSs+WSNiv5
         8RvkrMN+gL+GBUVi4h3LXACm7faONyljNfflK4G9+nBhOLtvx5VtREjxzgECF4zG0YxA
         BSoaNLE8dv31B6iRtuDtt6lkGLe+ov4OrbufGzRAiUc8wyHeNmFHUfZvvRZ5Ixa4dKx2
         qGnQkWFG5g+9fhRmQpkVLDkUeRrIy9aScoRBUnTcGX3R+wCP7QKFlvyph5cpQkyd/N1p
         0VjoEW54oTmr5ATU1Vh8TjkqCvtz5OeoJWigPHi5SYjWFH7ElDy8tyCW+BqeKxU7cZjE
         IGmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879386; x=1797484186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
        b=dL/11gGY8UeCUAm6XvgKqoa8mTneoeaFSdbmY7ybpTJNZEo7BSTYY2n/6rVrT/YWHy
         0jnEUBByYhDH0Jqc5hSNKvk8LG9k2G4XJmJZ/N1y81XOhWjm76NFm6g+74esx9vxvR9+
         n/b3fKYOVhnmmOZWFAPTf73uP9K7Zu3Ra+LZi5LeR+7W5qhHrOH8tQB54me7orLuk/IL
         XScF/40n3vo26KKv/hV08L1FeoKH0cM6obEFlph0P7DaFJKoKR4ScjvSvz2VlaQ3mPd+
         Fx2075GpKOQPmT0aeVsnCJeEh7aja0fEvdPtxbLgortTxn03AhdBDHjf7QQe9GUFKAXi
         N48w==
X-Forwarded-Encrypted: i=1; AL+hErG4kmSPz+/7fhl1CL//eDR8xrvVjZIS8AhDuumgzT0WnLk9u59EymkmDGcU2e38e9iMnEuK65dSsvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe/aX+q/2zY49kMo6pk/QLzIOVD65WvlOy9zH8QHWe6S3EbPgz
	2pSgfNy899xAmEZIfByM4pyf+YQnmZGORprMN2sHY7Bf6bzXdcr39oVp
X-Gm-Gg: AZFdTZeixXKqItPfQWcw64bH53O1zC6pS18+T52J2bIbPYnauJ1S5QRC0AG3t6Rylfa
	aYKMH6k2RNXf7w6+wNs96Kswpcx/DIVuYXz3KQ9PUqyqzOHhl/PnIeAKfsBUVQ4RwxTTGJhfLJO
	wbRM71yeEWYQO28mcTdOffo7UkIf6dGQFmHnSlCGQeLF7SYHrYbS2ev9l3+vGtnlfPoinphNVc+
	gDCzNHzgH9sgS+yl6rlJHxRa2c9GtyJ3pCIGLO6fIXdLsxoZQy1IVAjTOAJ18Q/4VKOh2sgvdMw
	PGeiolLnGOn12FKkB6UGGB6H6EHaSlESJhY7p/qjyi1v1ESLwql8FYlbsrnFk/IGgbdklDOVNMu
	AFcTbIi9fuU4VNOZJSG3yxIOZGolG5HkSQniT7fw1n6IGJzVq7PeMYyt66iJoe8kMQb2F+6QxNt
	YsYT1DnQFvLd2FwrdMOlqeVr0P0iXXg4HVtBGhGNPsbBh48Hz2aa/cvt6rNSdvXCC/VcWfuBN0j
	kmC2qAnFu3YzP9M32N4xlzu0tiqoac+7GG6YAED3bmLwaOwkNEvb3Tw+NR8jeyww0LcmpkaJK9i
	sX1dxRAs1w0hrHcOQzJQK5JfOZExuFb/SnG2yl3H+pGqTr473R64yg==
X-Received: by 2002:a17:90b:4fce:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b86f36175emr4979268a91.14.1796879386296;
        Wed, 09 Dec 2026 21:09:46 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm802413a91.0.2026.12.09.21.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:09:45 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: Binbin Zhou <zhoubinbin@loongson.cn>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	dmaengine@vger.kernel.org,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: loongson2-apb-cmc: Set num_sgs before populating sg_req[]
Date: Thu, 10 Dec 2026 14:09:38 +0900
Message-Id: <20261210050938.252491-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

sg_req[] is annotated with __counted_by(num_sgs), so num_sgs must be set
before the array is accessed. kzalloc_flex() only sets the __counted_by()
counter when the compiler provides working __builtin_counted_by_ref()
support (GCC 15.1+ or Clang 22.1+). On Clang 20 and 21 (20.1.0 <=
version < 22.1.0), CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF disables that
automatic store while __counted_by() remains active, so num_sgs stays
zero while loongson2_cmc_dma_prep_slave_sg() and
loongson2_cmc_dma_prep_dma_cyclic() populate sg_req[]. With
CONFIG_UBSAN_BOUNDS, this triggers an array-index-out-of-bounds report,
and with CONFIG_UBSAN_TRAP, the first store to sg_req[] traps.

Move the desc->num_sgs assignment right after kzalloc_flex() so the
counter is set before populating sg_req[].

Fixes: 1c0028e725f1 ("dmaengine: loongson: New driver for the Loongson Multi-Channel DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
Compile-tested drivers/dma/loongson/loongson2-apb-cmc-dma.o on x86_64
(W=1, CONFIG_COMPILE_TEST=y, CONFIG_LOONGSON2_APB_CMC_DMA=m) with
GCC 13.2.0, GCC 15.3.0, and Clang 20.1.7 (CONFIG_UBSAN_BOUNDS=y,
CONFIG_UBSAN_TRAP=n). Clang 20 disassembly confirms the num_sgs store
precedes every bounds load in both functions. Not runtime-tested.

Found by static analysis; drafted with LLM assistance and reviewed by
the author.

 drivers/dma/loongson/loongson2-apb-cmc-dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/loongson/loongson2-apb-cmc-dma.c b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
index ae5f2afee54c..6b8f4e53a02e 100644
--- a/drivers/dma/loongson/loongson2-apb-cmc-dma.c
+++ b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
@@ -396,6 +396,7 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
 	desc = kzalloc_flex(*desc, sg_req, sg_len, GFP_NOWAIT);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
+	desc->num_sgs = sg_len;
 
 	for_each_sg(sgl, sg, sg_len, i) {
 		ret = loongson2_cmc_dma_set_xfer_param(lchan, direction, &buswidth, sg_dma_len(sg));
@@ -418,7 +419,6 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
 		desc->sg_req[i].chan_reg.cndtr = num_items;
 	}
 
-	desc->num_sgs = sg_len;
 	desc->cyclic = false;
 
 	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);
@@ -456,6 +456,7 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
 	desc = kzalloc_flex(*desc, sg_req, num_periods, GFP_NOWAIT);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
+	desc->num_sgs = num_periods;
 
 	for (i = 0; i < num_periods; i++) {
 		desc->sg_req[i].len = period_len;
@@ -466,7 +467,6 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
 		buf_addr += period_len;
 	}
 
-	desc->num_sgs = num_periods;
 	desc->cyclic = true;
 
 	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

