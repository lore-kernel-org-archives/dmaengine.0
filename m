Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841642;
	b=1b4OyhGj4iI5EFT8KSqlGX2YHKH8Rm/VnvKpqg7qdQmCkp1V88IHg/65OVTeJo/aJNyS
	 AqVoZ2W5uq/n1B/Zb1DgR5waXGn7Jk/LhdA30cGfO58WONCENRtg7d/0JaNXges6fbYI5
	 G3lJcyQ7vu1VvSD60e0Qb/aAAy9TrpmSBUlGwl1Ah70LMbk9QoTpzHhmNT+FjE58V+rgo
	 hZsA5jD057WANN/xrk4awUbORCbzyNKHkF85Mv/ldVoGCfaV/dHA1qnHGPnVEhvUMshzY
	 wXp0nworu9/UK4J25KPZ8806Xn/eAwMOAreLtUfQpTngYv2OyORIn4sZdrHqKc0DwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
	b=gnvwptNZT5Px102UjKUsMBAp4ZknnheT7GKyQ2sL09t6uNpvgcNzQ8ydEa6L+gNmFboF
	 CFO6/E45+6FVyk48quySRLBoh4UyIhF6YtMbJoWE6DOVU/oS52ERUOS3qLFZxhoax/F16
	 Vmz74p5LksiOlG4e3slQsC0bAbtuj7Ug2R/Mytnep71AyTtizu9L4InOf5No96vjdygCD
	 5154b35TEG+FPTIJW7hnTeiRpJKz5+YE2RkCZfBW2sB2KkpANyIpNHvyVzvWeYzNOA04Z
	 xrK4/wiZk27PAvZ/7Xko3YkuNh5ULKR0eB8ExULH4cpz1ODeTxj0cLzyWcd/zwMd7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYjfmf5J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqS8l5N3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C92606A32F
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C92606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYjfmf5J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqS8l5N3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9sRY3135973
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=; b=lYjfmf5JsWl7Z0FP
	C5Egp4pSMo4ju2H6X43diDgqTyL3q37uRMToDTdd0JHJFIn7QugbVozUOoRMbxjD
	InOtY4WUourTb8nRs/5NFoEvnKXiyP6wEcn97fJaOV9+piZfJF9GDohKOzw5p7th
	jOWgnUKOQDZyMUEdBzXL9y+CZzbh3INA5cmnk7f0Zr3Y4oipCwDeod56IKD3hVqg
	K+DycrzpEAFJkam6XhxW7Hns6AdTauPy6CBBIm4cnOWyOxCrpyvujjTEvwJgvgvf
	FtdxEbE174uY06qaLL8+6sCaM+M8YzsZM6xzrIJqjNEHDa63VycWBod3/0GGkOTp
	5qxpNg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520gyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:38 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so911253b3a.2
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841638; x=1797446438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
        b=VqS8l5N3Y1bFiN6llTpIhjEWRpG+pjeOrSSjLoFsYEuY0G3X16ahk0W3F+qS4YP2qP
         ftXytjs9AUyFEkYZvrm/NI6HbYt2bjv4kj4XYz1k0YKwErDwaE4k0ergGXvPViaPyEe+
         QQVHxJrVG7f6g+F4OlO6VYfyhi/kz6cfSLzzOI9oT/mNEIIUsPHKFm+0RiiDVI6zOqG3
         fP496lT5P/XNMDhNB9H+rOVtUQLiu4EWZiLtAbHgJwbrIvStyJ6D8/u14Yk0gEup0buE
         qKa3fYORhCGJtkDqwINhG1B5/QTkdVsq1DlTKOdUm+vouVBn1LYj56g15z1KGQkBq2Mx
         EUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841638; x=1797446438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
        b=rlyuOC5q/5n4Z31pnh+F62xKM9mrqEvvzR5VoctEj7deAMBERie7gNEvG/0erCo+2c
         TBmviG8r3J+9/qh08Yg9w5W/MSjAmn6h8SoOFwqI0anpryoqF8C+sIqI/bpP4y3Tu6hn
         Wv4V943U5jZYV0SW/vYgmGwstJO6xN+Ip+uacFenuaxWyXNVyDI/RL7WlZIQUY2PXkyi
         pgqetsXzo2XtVkSZIgY6tAtTqxBlSSKVhzGnQ977tKSeAAYHj+Ukb49zL9w/+otDyB+v
         7uTuLuDgDIY1W77DpKfu4Sx0b/or5J7fDlXlWVVJUw5QsBzGLDuMd16l4Cs6KfZCfqfU
         /q9g==
X-Forwarded-Encrypted: i=1; AL+hErF+j565fq+E4b6Vu5EkhLlUIR+moZ/AzELKUWhQqmis2c969lUsmqwswNXTsVmHNwDibcghKcr+7YQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGalP9krE1Tmu6ywEQrK9sE17W10Wwdz5nyQlpCviSO0aBNZEqp
	HBoXhYd1jq3BlBMFMSGnGPaUj/bFCEMogrU/Pb48jqB+ZzzoMncezHiac5LBuwzSk0ma0T6pXja
	CX+Wxh0Sb4SQ0ZQdOnbF0ZAQLoXU7VKSPZ6HszHe1cWwtCz7/jQn0iIliykzuX5Q=
X-Gm-Gg: AZFdTZc4cy9v3FRrg0MGBFsOb1dO9CNnL2i/f9LrSVldi5v2SFZ5e/OKRrxG0RDzc2R
	k2gBhFRzZ27UL//9fuvnagvEonNQuiDJPRu9MyTC4VwxODuFqzeUidrbgIq8Ig9zttkdGxO9a/z
	P5EXKWBobucZOT1lp3qoiVo5EV0EuyeKBwe2tvYZTQXsEonQXPoCrRgSSxUct94ZesM06wqJS2/
	BD01LrNKB38lM8AWFrxfGCoWLBfvbW++n3Nyj5rKqeNupKgeB7z+PwuSzIthdzn/IGMf5b2tDtn
	YOYeiH3PqwBg876hQ6B2w8dOgvUqevo9xiW1EBNaqVTEF0lTOJpYEibq+e2n+8LnAK5S/IQJjt1
	sry72SiNf4g0o0ONKQhrBxCxldMywcDd0uNurL1/2W4IF26Vy+fE+QnfuV0rXlYLJqeVIPd2OFm
	olLzi3C9ZulCiwq4dCL0ZFJE+DiJnqjCwDLF/j1Flt5Sm6iA==
X-Received: by 2002:a05:6a00:1c8e:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8e4fffab326mr3694034b3a.48.1796841637667;
        Wed, 09 Dec 2026 10:40:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1c8e:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8e4fffab326mr3694010b3a.48.1796841637133;
        Wed, 09 Dec 2026 10:40:37 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:36 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:36 +0800
Subject: [PATCH v2 8/8] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-8-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841604; l=5708;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=FL9inkY5aqmfvsdvfKqJMcrQ0ySxzYJym+T6ynOp1EM=;
 b=WHwxOnoaCHgB1dmWzy9RJS5P6VyL4fhHHz0kjEGH470PEsx2rLEN+dV/F6y1RF0M4T0TKdKW6
 8fVV+kZer2/DLil2N2eshUU6kGtfqb2yBCsd1rFzTOc5c48bqXdj99B
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: ThaDN-UqBZIBY19c4fMLkrIh1yF8Dtb5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXw1PJ/8hqzDT4
 jkgZM7frKtGjGjUWscqrRSnbbYt71CSm7Sp65DjkO1WVrM4iiVBInmzBoPCn4N/ViA0AI1MBlou
 0JCY/hjZdyb+Z5uste6MURVsFTcVH/y2SZCHEbmJDfiaSwjTbVS273zg3XHRVA1Bt2+zsarj4Sp
 E+XtUeCyVsoElb2ldhUqSdsJIzFwSun/ZWJkJkgKBQeeWWR0fpyJB/DqjPetIRCZBBzpwQfZQhb
 cO+H0ysJW7lrNCJ+93GzTzNEsq0Qmy/eox4eloLhKLGm9jyXNfAmWP46XCMNi3NBCUv40j1tV3h
 N/nJh27au2gtn7zep/QmgCacQ5ACwjgPfk2H2me7i2Jrlr7A/v5r2fgxJM7zxKSXnAeUq3ioaXf
 oW+wKxi82zR0qvFUZuFNDVFPamHLIHTtYJM82f9NI83PwD6js6VBqJk4U5V7EY92RljVWuacorY
 7XJykw6GpYciOGNUU2g==
X-Proofpoint-ORIG-GUID: ThaDN-UqBZIBY19c4fMLkrIh1yF8Dtb5
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19a0a6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=auT26xJbKrt_Gqq7XJYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX30SJR8WOb2Yw
 WzUUp6I26IJTrTizHK2Wsc4PpP68uMR6YCMe2cPcJZbUKp/POgCXgRxIDyabvuhGYEJetu1ODh3
 JVPQGrSgYoqA+CrukvXCx2viYddibdQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Validate the input length against
cryptlen, keep original entry counts for unmapping and release owned
tables and views on completion and failure. Terminate prepared DMA
work before releasing its mappings when submission fails.

Prepared with assistance from OpenAI Codex.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/cipher.h   |  5 +++-
 drivers/crypto/qce/skcipher.c | 66 ++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..c24dc170f141d48f2c402659e5148e33dd7b0132 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,8 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned input SG table bounded to cryptlen
+ * @src_view: input prefix view of a shared destination DMA mapping
  * @src_sg: source sg pointer table beginning;
  * @cryptlen: crypto length
  */
@@ -41,7 +42,9 @@ struct qce_cipher_reqctx {
 	struct scatterlist result_sg;
 	struct sg_table dst_tbl;
 	struct scatterlist *dst_sg;
+	struct sg_table src_tbl;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	struct skcipher_request fallback_req;	// keep at the end
 };
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index aecfa2021b384df2d9c727abde665e0d19e8bc8e..d60fb941cc69d377b68d48bad73bcd7536b5f965 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
 static LIST_HEAD(skcipher_algs);
 
+static int qce_skcipher_prepare_src(struct skcipher_request *req, gfp_t gfp)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	int ret;
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->cryptlen);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+	return 0;
+}
+
+static int qce_skcipher_check_input(struct skcipher_request *req,
+				    int mapped_nents)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == req->cryptlen ? 0 : -EINVAL;
+}
+
 static void qce_skcipher_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -52,6 +85,8 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
+	kfree(rctx->src_view);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -75,6 +110,8 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl.sgl = NULL;
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -131,22 +168,34 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req, gfp);
+		if (ret)
+			goto error_unmap_dst;
+		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg,
+				       rctx->src_nents, dir_src);
 		if (!src_nents) {
 			ret = -EIO;
-			goto error_unmap_dst;
+			goto error_free_src;
 		}
-		rctx->src_sg = req->src;
 	} else {
-		rctx->src_sg = rctx->dst_sg;
-		src_nents = dst_nents - 1;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      req->cryptlen, &rctx->src_view, gfp);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_skcipher_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents,
 			       rctx->dst_sg, dst_nents,
 			       qce_skcipher_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	if (!qce->config_before_dma)
 		qce_dma_issue_pending(&qce->dma);
@@ -164,7 +213,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
+	kfree(rctx->src_view);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

