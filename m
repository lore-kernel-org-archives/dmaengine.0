Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841621;
	b=hY5qCw3BYeC/cx3k2qMw97u7XGUXTtRlyMz9v/5yrZ4V+E6znAycIKwruZd7u48KVgzx
	 3A9TB2wwj1f/Va6iIFs/Yplzlgb0KRbArxldgTXAY0+dt1xmBcIUfzCkGXuezl01vUsly
	 GP0h+iFU4cSrBIsU2W8dp28tAbJzmUhFpyAl0yQDDopX2I0tTAL4QdZfYk6PW+dX/NecK
	 7chxdLs4xlnXjakg6LmE8I/P8dsWOgs/gthQYcPKJKf7/I0jSBr3PyY8r6HlC9C3VJWXu
	 au/kvMgACg0LXnrqzDskf02gONFegvaOBWXKIK/oxdMJKfzPYJMwx2AopveJKKrzSww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dJrPZo+QAN/l1wz1+hR969R5TuI08kKdR8sDJ5TcbrU=;
	b=hvyp7WrUfQMCzFU2RE4RewqxhS6gkMV2fUkxtUp5402Z9DHdRu7yiegt3Z5cFoNNL5Kb
	 OS5Uu2lLLa7CTQdhKW3boW4USY1rv8SAcpLdNV/qFBSrxxeMUaXA7W8cACdm5E1r91m4F
	 pg0vomCvXE/Rx75f06uEMyTSmpBA2j4kPsheAN8sOo+CX/WC/yx9gZDVZPSoZmNyVEnd/
	 HYlArNS2xgm99KEXB8RP+Ir+LRSGFc7QiFWP2F8cpPyVQsqckFsjyjJUGc7+7Q66ve4QO
	 lz0ArfiS+4UWYPkyRYFeOOY/JQZ5X6roS9kAEDV4CuqldZ6bAU4hEb5dZyja7GtC9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqjplvyZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IplzV7jG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876E4606A680
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876E4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqjplvyZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IplzV7jG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9sRT3135973
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dJrPZo+QAN/l1wz1+hR969R5TuI08kKdR8sDJ5TcbrU=; b=GqjplvyZVUc29wWq
	VzxU3guno7B3SOmscHrbLZaO2mxBgAIvadoEM50isGhfKm0jXSd8bhtJXaIJtwcg
	kezBGxFmoYxZrhqTIvpIpHNb3OKTXYqzMpqW97aoqk4JP7iksw9HlJIQTsituQ8l
	xk7aVmzAZ4Ok3rwvyaB2iUOyntZfacvBmjfe8adrXorQT2FLy6/wbkbRAO6wMO/+
	qoku0XZk+w4XPSw6h2ETYLK4CVJBly44imGker8w7jDGf3QxsxvU659G4J20l828
	ySKDPE4omnOu1d1pTv20j5XZEOeYbNqCghDgN9vYROhWipDgY/ZForilySWV/fPy
	3JSpAA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520gwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:17 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0cc88f3dbso916877b3a.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841616; x=1797446416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJrPZo+QAN/l1wz1+hR969R5TuI08kKdR8sDJ5TcbrU=;
        b=IplzV7jGG9emCVtfhJnOAvl215cacSUKHdYuc4Xj0Ff+I6Or/BMEU04U32/Eeab54B
         BR2+1RTp92UDEtz6PaoSCWjToD3RxvAXSuuNaBl8boBNym4dAY6UTnqwevwm4bjFff59
         AoyOYGUDPK+awCftrErPblfyFnNfca8NmJe7xMNsHsYLooHMkyFvOqs1fihYxu/VAgX1
         pLftC3rmgyTyxtids1SzkErzw7hyyYQjIhNFObsuSoSc+8qvbQzxedNC2dsOeu7bLc12
         6gjnF15dmtvOelUWhm16PWd9m6/1yOcwVJhj7WMMlBxut6TM/krUFh1fLj79/mBZiaor
         xipg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841616; x=1797446416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJrPZo+QAN/l1wz1+hR969R5TuI08kKdR8sDJ5TcbrU=;
        b=Q4p685IS4GE0DMNaHYSg8jO1Fj9kpMQMZTBrB3W6cUcFTZv+HtRc7dLpiN3tn8DcdU
         xMDeXN+1DoSKpuwqLYcyuGhVlgdRthgw+E/FokzbsLujnuSR+rIlH4C/LyF1YmOOpIi1
         QW05sjHiWb5GAazXduAEhPTW/KTR/VbtKsaRvpY8f/DvhE0bnSHBw6sNjDI90FnbBGUT
         sdBobHsfd9Ov2oKYadUgkCigCfSuZnGrjQQQQ/j6ABVKJ6FOhitONBPonBx4TGZQAYVf
         kLOI/76KHVXl3JCEToKbRmd/amyYRdn2j3slZwPa+C2/rWihjxsDjEtEdkjttNhTsDnE
         fZIg==
X-Forwarded-Encrypted: i=1; AL+hErEvKy/eQXZmQmkOc/G6iiGrX0xV51PRRCi2TCU3IyXDQ8EFpJurB6eJ0u6K0+WXaZc4nJcNyXAKP14=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrv8a/DgcZmblz1psXnuHl1ynekheBY3eiMfcw/mat0dv1AB7G
	O9r3tiqVyLPpId0AWvmSjiUdUSzSistOUh5ATFHyUvkgymrnjkSTiRMZ98IHJsRWLBfQ6H42//D
	BM/HKwm2CrpGik5w0HbeGA6BfSzAZNPz0cROU9eQuzqMwfXw7NE6/ho3snIsznkQ=
X-Gm-Gg: AZFdTZfXpie3jqKXZ9lYA/KF/Up0Dri17ctq4ZZx8HOz5IJC6LLShhQmxrEzysjMw2d
	BHs0k+fdBYzyd8++N1CLtiPc3Qoz1q+iFu7eePL/gELA8ROn1QfQL6dAjwyrxbavUokcEQkTFsR
	Y511YS+0QiR+AAFw7avT16m9cNPPEkOBdT0VHL3W9sq8BUzUAqXaidP6UWbUgAbmbhlAF6VaH6w
	h4RAJYMlIefkhlHh6OgRQYpQk1hQD6w3NVN+UFzKyG2le1AWnzIq/2fKvkQZ8wOQuLP5S4P/91j
	p5q+YSkcykJu+b8LsyQH8k6MUGzE8nYt8YQRpCoXN2WQG12HSyjDizZkhNJE9f1VAaeUnK+K5nb
	cDewOT/r0ml5HZnVXYc5UenPp9l8EDPQvD/GcF3X4mn9I7xE5hPgrMmHnovu95xV2w7y7l7mJQP
	yDdR0buBAjhwqtE6ofRJd3pLI8UazNJsXXBWRhF0ipQ55f+g==
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr4206153b3a.33.1796841615950;
        Wed, 09 Dec 2026 10:40:15 -0800 (PST)
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr4206124b3a.33.1796841615318;
        Wed, 09 Dec 2026 10:40:15 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:14 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:30 +0800
Subject: [PATCH v2 2/8] crypto: qce: Bound hash input DMA to the current
 segment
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-2-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=7382;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=1kAiM0eQ4plDmNys9eqI6ygwYVGu/qIh2iDd8Q4DKg0=;
 b=4P7LK66/l0SaGnHy2IbkSOSZK0jbIYi90u57XfnE58Dmo5LzwqU9u4bUTi4mwiFIWK5Rw7eDd
 Himcuv3rmaYBk/EFqY6/ygHwn4iWbZK+BRpYhEmWSajkCufO75rZpKJ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: mfk2Yn85JAs_QP5H8hjaBR-SoqZmSyU4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX3+GbTqcJ6A7X
 okBEy1OxKYzDMRd46n7ek8op9odPTetDvSWOc0/92B/TpSxDGn0IOZcSYYEZ7JOWCTUqgQVhzPF
 OZPWXTOMYCqwUhYScx27bzOlRtoB8mbmbJ15rlSE37aecveJi5wxEvad7UuEw6SPdugTCx+cKpk
 m5JO+k1N/0KVG1ecXhPtxYXqEFScVP5WM63xPgb17dWP53OUQ44vGPkOWCaEFdcL96Tl+IlUAmu
 7UvYvoh7oncx62qAywiww1r2OTmEXTQ9MR4YceY090jIrwFZ9dQPsKst7RXxNZ2NtCHDrEzPItu
 t0gpuVDC+rmVTicoAf6A5uYYGSmKvW51cblTg6Nenigbsnxz/CuqKSmP3h+RfH2EBED7M/HjCSC
 POOjU1JPg7p8pX8jaKfqviEDnhJZ5XNX1fiCJRu5Vj6ED3YKftgjoKyfhg7hJ+lM5ud0Hhpf8KZ
 u1GxqKkv4ME/Gb1utdw==
X-Proofpoint-ORIG-GUID: mfk2Yn85JAs_QP5H8hjaBR-SoqZmSyU4
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19a091 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Y1m5HoMnF3-sqeE3sw0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX2BQSDryNOKdK
 brDUgCbDDSLXaxezdAPaeWNLL0TFBEwdUzHQRcndEMlYJTH9eaw/dd/kaWugaz29SS1XxDB1CFN
 36KxROKjEtrc9KRCD6uQyN8bRCYq1tw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1011 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

Hash updates submit complete blocks and retain trailing bytes for a
later submission. Reducing req->nbytes does not shorten the caller's
scatterlist. Counting entries with sg_nents_for_len() and mapping them
in full can send the retained bytes to BAM as well, exceeding the
programmed hash segment and preventing request completion.

Build a source table bounded to the active segment without copying the
payload. Validate the mapped input length, pass the mapped entry count
to descriptor preparation and keep the original count for unmapping.
Free the table on completion and submission failure, and restore the
caller's source list and byte count on failure.

Advertise CRYPTO_ALG_ALLOCATES_MEMORY because building the table can
allocate on the request path. This lets callers that exclude such
algorithms continue to do so.

Prepared with assistance from OpenAI Codex.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242399@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/sha.c | 83 +++++++++++++++++++++++++++++++++++++++---------
 drivers/crypto/qce/sha.h |  5 ++-
 2 files changed, 72 insertions(+), 16 deletions(-)

diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 1f929b8d7c5a8c3dc977796b4314ede83318125a..ce2cd316db4cd9216c033c3953ccf87150ee6a27 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -6,6 +6,7 @@
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <crypto/internal/hash.h>
@@ -31,6 +32,46 @@ static const u32 std_iv_sha256[SHA256_DIGEST_SIZE / sizeof(u32)] = {
 	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
 };
 
+static int qce_ahash_prepare_src(struct ahash_request *req)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	gfp_t gfp;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+		GFP_KERNEL : GFP_ATOMIC;
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+
+	/* Exclude bytes buffered for a later hash submission. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->nbytes);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	return 0;
+}
+
+static int qce_ahash_check_input(struct ahash_request *req, int mapped_nents)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_tbl.sgl, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == req->nbytes ? 0 : -EINVAL;
+}
+
 static void qce_ahash_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -48,8 +89,10 @@ static void qce_ahash_done(void *data)
 	if (error)
 		dev_dbg(qce->dev, "ahash dma termination error (%d)\n", error);
 
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	sg_free_table(&rctx->src_tbl);
 
 	memcpy(rctx->digest, result->auth_iv, digestsize);
 	if (req->result && rctx->last_blk)
@@ -78,7 +121,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_alg_template *tmpl = to_ahash_tmpl(async_req->tfm);
 	struct qce_device *qce = tmpl->qce;
 	unsigned long flags = rctx->flags;
-	int ret, src_nents;
+	int ret, mapped_nents;
 
 	if (IS_SHA_HMAC(flags)) {
 		rctx->authkey = ctx->authkey;
@@ -88,16 +131,20 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		rctx->authklen = AES_KEYSIZE_128;
 	}
 
-	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
-	if (rctx->src_nents < 0) {
-		dev_err(qce->dev, "Invalid numbers of src SG.\n");
-		return rctx->src_nents;
+	ret = qce_ahash_prepare_src(req);
+	if (ret)
+		goto error_restore_req;
+
+	mapped_nents = dma_map_sg(qce->dma_dev, rctx->src_tbl.sgl,
+				  rctx->src_nents, DMA_TO_DEVICE);
+	if (!mapped_nents) {
+		ret = -EIO;
+		goto error_free_src;
 	}
 
-	src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents,
-			       DMA_TO_DEVICE);
-	if (!src_nents)
-		return -EIO;
+	ret = qce_ahash_check_input(req, mapped_nents);
+	if (ret)
+		goto error_unmap_src;
 
 	sg_init_one(&rctx->result_sg, qce->dma.result_buf, QCE_RESULT_BUF_SZ);
 
@@ -107,10 +154,10 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		goto error_unmap_src;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, req->src, src_nents,
+	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_tbl.sgl, mapped_nents,
 			       &rctx->result_sg, 1, qce_ahash_done, async_req);
 	if (ret)
-		goto error_unmap_dst;
+		goto error_terminate;
 
 	qce_dma_issue_pending(&qce->dma);
 
@@ -122,10 +169,15 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 
 error_terminate:
 	qce_dma_terminate_all(&qce->dma);
-error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 error_unmap_src:
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
+error_restore_req:
+	req->src = rctx->src_orig;
+	req->nbytes = rctx->nbytes_orig;
 	return ret;
 }
 
@@ -470,7 +522,8 @@ static int qce_ahash_register_one(const struct qce_ahash_def *def,
 	base = &alg->halg.base;
 	base->cra_blocksize = def->blocksize;
 	base->cra_priority = 175;
-	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_KERN_DRIVER_ONLY;
+	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+			  CRYPTO_ALG_KERN_DRIVER_ONLY;
 	base->cra_ctxsize = sizeof(struct qce_sha_ctx);
 	base->cra_alignmask = 0;
 	base->cra_module = THIS_MODULE;
diff --git a/drivers/crypto/qce/sha.h b/drivers/crypto/qce/sha.h
index cb822fc334dc187cf1c66e2a332822a596ebcef3..84fbcb5acc00fbe1c976fa932b97de614a21efc0 100644
--- a/drivers/crypto/qce/sha.h
+++ b/drivers/crypto/qce/sha.h
@@ -8,6 +8,7 @@
 
 #include <crypto/scatterwalk.h>
 #include <crypto/sha2.h>
+#include <linux/scatterlist.h>
 
 #include "common.h"
 #include "core.h"
@@ -28,7 +29,8 @@ struct qce_sha_ctx {
  * @flags: operation flags
  * @src_orig: original request sg list
  * @nbytes_orig: original request number of bytes
- * @src_nents: source number of entries
+ * @src_nents: source table entry count before DMA mapping
+ * @src_tbl: owned source table bounded to the hardware input length
  * @byte_count: byte count
  * @count: save count in states during update, import and export
  * @first_blk: is it the first block
@@ -47,6 +49,7 @@ struct qce_sha_reqctx {
 	struct scatterlist *src_orig;
 	unsigned int nbytes_orig;
 	int src_nents;
+	struct sg_table src_tbl;
 	__be32 byte_count[2];
 	u64 count;
 	bool first_blk;

-- 
2.43.0

