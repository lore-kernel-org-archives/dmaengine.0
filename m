Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841641;
	b=smBr2ofr2oplp4OvfDaHj/Gkt9ejXgRLv5GtMJHXhzJvedpSS/a/wWypusLe4X1iDpQG
	 9RBjMhnRrNVmIv6GiREgj8BwWErpOsfqjoEpfoL/r4BA97bij6vS4r8W19phegNJKr0/x
	 UG2vA6kS/a5mWaYX6sUtKUpjevRQxR/apUjq+mdkZvaYLn1+pfWyHaNHEbg+aqLy7sfzT
	 QylSCpAfM/21RrLWBt+JEQHnLYOKVe0KNnUREkZcbm1Os9xRZRVky8Qi0xzLa2hkNoXHU
	 cSDCplPYnO5ZxJXrF1E3oOLXPzV+r+X0U1uv/pCipXDjqFlRlDnvBcxtJ93vOKeWuzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
	b=q/jjlL/forRfteFceH8Oy1V4VnWcxe0r3+TOj5ZhrKhfZn5yS3N4zIsnJV1J4Sg/HdHO
	 URJlHxhzl6DTWiD6xQU07yATS8a71PeDGTb8dYovX1jIbYkqgktkTflef3CaWkHiQfcRS
	 CONQdmL8+Z7yUAJgO5VUwFW+wHgcwpM+AxoTGPnAWJYWQY8p4G7rAnbG5rVYcwsXNoEdi
	 zZPWcDFDDcrvzByRuEVtmoWox5znrEJP5TnFyqbMhcmBMDxe6W/IASu8WU3XbCoIok9UK
	 lnZZlAOXX3Ud5BukGOm8w8zqtgjfXQaLHur9AINTswGQQ+NyNTZsTCMc0d4eXi6hu7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBRWZjh1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaPjVRey;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A89606A334
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A89606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBRWZjh1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaPjVRey
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9IX3VS2019493
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=; b=TBRWZjh1LktqsYNj
	uz03ZcxqctuWEmgDMXW7He+zoNDFP9oD+VcnxvSdWKIKPKnf4noq8eCEIkDF7Jzi
	lAxJ508+k3tdGpX1edu4utnZPQGcVblCLdW99ll6SHvl8yv0BqY8HMVU2HiDgeZG
	iJ5yCHn6EMFCd2+XZsf9GY1RfiQkqMZAgvUWqETPYL6uw3dUDnfbZk2cmDviM0TS
	VLAsoMh5iFlEXlNwPocOyM/7lirqhSueRIV93rl3rgkupMWeEPdeEq0QKpQOWjml
	BEyYqoJpoQXny2srkynztsHVbuS/qjus6uYp9dOJsGYR2YC52IIK++H/EMFRO7Ue
	d7TWkQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn9djt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:35 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so938924b3a.2
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841634; x=1797446434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
        b=MaPjVReyJ1pQMiNQ6iqxyNpKqwlYcOb05SQJpYKJVxz9OWnqMe3s55HxhOx1NJ1ZPe
         aa3uT7CVRstj7ulRpQZEGyIO/Q00mpt0sKalVQG4traSDA8ZzbpiAky6uFSpUlRs49OK
         Mz8ROX30W1xe2mD2T6M7cHXCUyxLKTzmNTbC0x8aXLdE6krgUQakUKetrNuvcgAAndBS
         i19Q7kN93VSTj6gtUk5SNDUvYVhsoUwKWOOR5lBTBfd9qTP/Qif9eMqswcupCgZY3Y3/
         4/APztoJR1Pe+M6hUYKd6HMuPlVJAHJeKUxseWWS76nSxFDIAxy2nG9WLFIaulkuhYs/
         IdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841634; x=1797446434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
        b=UUDOZGmn62sgy0RPkubhifyMXXYDkd7Kvmf915AoGMNK1tYtxmSIVjT3YYbJzMRPju
         1M+CLY2ENsi5oVuY2Ua9MNRIqV0jiXTrc8AkSY9RODKnPFWa+m+Anx4n59L8TtRZTUgC
         cuQW1vse+zHPyIOxmd0Xo4pIGADymq0aD4scY/zbW2kRWH21umFTqqhFvIJIW2FmfDVb
         o8L8ZcP7vupebD813sSlMLmxkryxrIl0I/V1n4r8N4lpFIw6fb2DRJEQDeVjeQ1JfHBz
         Tk5ha6mpTQni4gfvWGVg+wPQZJjeecg7tI2rmLuDPUDvA8OcyeDZOdOgAUr5056J7sz/
         ceOw==
X-Forwarded-Encrypted: i=1; AL+hErF+XesmFwFSO4HBdxfNTPjY8JH2x4Jyp/UnXYnuWuOO4B+hpr0F3r6895N5XmL7wYm9zNFLR5SkQUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCtPYFw3KVn+wVE/dCZKIcFRCDf8LEUsh/WeALEfH+0/x7o1lI
	GbG2sgxUf3vE9uXk0zRU2Y+bZhxDfid2wTY386V8tPYwIXXR3pXxuNTW9fWoutLpuIDcHQQVseZ
	/Orwbdn0VneN/CzGPRDK0KRQ7fLsSMAwLd6TGRjeRRwet7lpR5QJBiaKIdl9pzqk=
X-Gm-Gg: AZFdTZcKCD5FvBSFEIeZHqYa7jGeXGtSl/AS8zQNTJhKa4B7LanTaKGIrtB7DMcazoA
	wOyHJWt3CLYaCPzOLMBTX0k1r5+lHaFE8wXY0LwIgSbbh48ayZD3BxYLuzEP/KUehrRMvLRUbGn
	ViEV9vAJeoAJ9wHa4MoMRHL16a1QHqXtlN3PJpjxxSFD7RGL/dU3orIdA6xiTMUzDhOyikg2sXg
	3eh2YAppgmGih8G9BfZX6Gt8H79jvCEjb7162lmQO7keA0DSJcHsAPlEFHPnxJiT3EM4kgMGi1D
	OnDGSZigA6tJmb0KLXXi8vodbqd/KvILcT3HT6yqydbX6G5EDche/ygaxQRBhbHg/3+n1CpQOTR
	RO7vQ7hS/oNvzKxu5xtZ0RsAYxDp5sqa65IzwI0wq3TlHkEEHxye3UyX5gDrTxDz9WthlvMf5Hm
	fYTDLTNk1BihNdwhCnwrQXaVXBB0IssMtcZIiQBgA4cr94kg==
X-Received: by 2002:a05:6a00:990:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8e4fbf8df1cmr3765848b3a.36.1796841633924;
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
X-Received: by 2002:a05:6a00:990:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8e4fbf8df1cmr3765828b3a.36.1796841633491;
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:35 +0800
Subject: [PATCH v2 7/8] crypto: qce: Size CCM decrypt output DMA for the
 tag length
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841604; l=3150;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=LEpKD3KvXiXJEctHO2syq4G9EKK6liClZoA6r1DyhAM=;
 b=YGfioVrMYWkrQJrYwmjfY1AIZUG/9P99K9sVgqbFMKvIwoI9Uwm+r8ZVdmMakGzTWfD0BkPRZ
 tGVGto49hMvAUrvMNAL0LyxJVyVuSU8oUEawAhP7lcFoSJUflcS+icZ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: 2Is-i4fpSQMcrNLwtiExDM_qSfpIcHEA
X-Proofpoint-ORIG-GUID: 2Is-i4fpSQMcrNLwtiExDM_qSfpIcHEA
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19a0a3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MSZMnWkD6AfWQVb7Bg0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX8KibJT0k0scc
 P1LoP7yb6prpOnjRZRlX1P3kG/5LUaxJtKrm3kKYWAK+Jns53mBv+Hc1/5aXeYoahBNtxWc66F7
 Qj3vLflKS+s5b4zI0KVCjaHFeGnriM4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX+RUn3Eq29Ieq
 GtjdFBw3h+YiSuo0s2dl8OvYDqNru2tg6iDMLCVn1p+A1yT2UriH9nKB06kV++c584avHQm5Wii
 m8gKdVysjR7yKjYxJsr3R7iqAxyeDJoD2oLuaJljMKGKlz21hGLIVdxpQkwcJMjE+VbIr4P7pwB
 DZ0mIWXTfAAmT9hHL+AN7NfxVyllW/nEkINU57DarNtNDimtU9uRaamprQiXpwx68iGGgNVZZYn
 2NjYymFpYO5lbFxHr5hhI/8ccFBL/hxiWAHh9Xv1lDmSO9TLfpVszCoJWbUrhZnQBrS9LjA7uc/
 3HaxUe0i1GskZg9uM1RY2meNAWdqjFD2KZxKlEpYrzhxzLfS5axMNwg+aPIW1oQ4zB91MQLgiOp
 I7qGncSrfC29DWSWUCIZMSNLX0/8rWv5wsZAlXQQDyFDb6bXUX3QFS2+1GJ8OBGaZDR/aCDmnVi
 SPhd+Lbfxr6/tOukknA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

CCM decryption replaces the input tag with an equal number of zero
bytes. The driver instead requests a full BAM burst for the result
buffer. When authsize is smaller than a burst, the output DMA waits
for bytes that the engine does not produce and the selftest stalls.

Use authsize for the decrypt result tail and retain the burst-sized
result buffer for encryption. Validate the mapped CCM output length
against the payload, formatted associated data and result tail before
submitting the descriptors.

Prepared with assistance from OpenAI Codex.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242405@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index a42e29750182ad43e8b487868856cbb82418de94..ff7a83234140c999fda502383f01e23bb2ed0bf0 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -92,9 +92,15 @@ static struct scatterlist *
 qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	unsigned int len = QCE_BAM_BURST_SIZE;
+
+	/* HPG 3.10/3.12: BAM decrypt replaces the tag with equal-sized zeroes. */
+	if (IS_DECRYPT(rctx->flags))
+		len = ctx->authsize;
 
-	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, QCE_BAM_BURST_SIZE);
-	return qce_sgtable_add(tbl, &rctx->result_sg, QCE_BAM_BURST_SIZE);
+	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, len);
+	return qce_sgtable_add(tbl, &rctx->result_sg, len);
 }
 
 static struct scatterlist *
@@ -432,6 +438,29 @@ static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
 	return ret;
 }
 
+static int qce_aead_check_ccm_output(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 expected = rctx->cryptlen, dma_len = 0;
+	bool decrypt = !!IS_DECRYPT(rctx->flags);
+	int i, ret;
+
+	expected += rctx->assoclen;
+	if (decrypt)
+		expected += ctx->authsize;
+	else
+		expected += ALIGN(ctx->authsize, QCE_BAM_BURST_SIZE);
+
+	for_each_sg(rctx->dst_sg, sg, mapped_nents, i)
+		dma_len += sg_dma_len(sg);
+
+	ret = dma_len == expected ? 0 : -EINVAL;
+
+	return ret;
+}
+
 static int
 qce_aead_async_req_handle(struct crypto_async_request *async_req)
 {
@@ -515,6 +544,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
+	if (IS_CCM(rctx->flags)) {
+		ret = qce_aead_check_ccm_output(req, dst_nents);
+		if (ret)
+			goto error_unmap_src;
+	}
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)

-- 
2.43.0

