Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854850;
	b=0i5wqEp9n3Jw1w+6EEGUkms76dmMp+QmPqAiKMOUUw2XeIxDxoyOpyjTfxzTE3y1POZh
	 h296BFlwpGqNGHjcbFrhLF8Kj6DqjgheRWwfJSzvQtK5ZqluJTRIQ0zq10AfwOnrLE7RZ
	 eazh9YBxy3+qR+V/O1OA72jP8x8D/cXSpp2D+ks6R0Oq/fpuOKlIQC2I6xAFDX5O/4OjG
	 1LQ0/+ZU9+XrxBlfdITJqq5O5qd0extATvclCZDuB8A4DKCHXUasVNBoQ2IN0ulrsE2o8
	 jMXuhaNEIITkXntt5N4pi0PO5T8ktqFCHelOfKFHjUud6GikNQ/oVk/LUPvW6OaZqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
	b=NpFTfwOPg6dxKbTd2A7CuTI7mxIUT6TOoON2bWpewrFOFvgmA8gOH9B19rvutxnbRqBq
	 KLotPXVLAoTglBPIAlPKAUFvTLcpAXYLKIrsTknBCoy+ZzQ3QEQ8xwO3dOiTGIPTdkwfg
	 G+hBGzR39eRktFFBpnlM81n648JlQamEeZB6e57aGLmQVJUpwkyIqBl3knptXCr+DJMxz
	 GIeCuzZ9bayh280cEKXM+rVJm3ozr+z13S6Y9TT2we/yzUeJPjIHP3Kw9YIiMy4ZZx5uJ
	 zvRGaw4AQJBgVdhtAN/h7ZmNOEADnNN9y8GsfbXu7WOtl8cCmrF8y+X+Z+SZnpt8J2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D6A606A333
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUpAe2924227
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=; b=oO+J5pwAQ48OahF6
	d1Wgkqx/eVhinNUnNG6AY0JGYB2QrbRLfAzXmFmca5a3Uhc6yTYscwUGU4loF5ej
	Uh3MhyfUkoHxqIcHSfTcDZUabelDv7mNOyZymbjiKESQtaLKE0MXPYXD7QMonaOC
	r6Y/LJSahpNA6RhT/V+KbC4tBZiquRHaeEuXB+nyF6mlH/8N9hFrqvgMi9b3/Xmo
	yKuy6KIKa0RpJwUf3lJb8veqlW0JncfRdPzBHOixI/MiO+ynmbzEDII5RWPwfEjZ
	DcEjD1nUFxTbsUW1PCmghgKCnXBp7Dd5C3POAu5d2pQtoEEFqz36Ll3tikQjqKdc
	TjdCyw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js3kw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso38862765ad.3
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854848; x=1798459648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=VbwlHn3N+XMnzCnSdPha3bNa7NMOTJkiujCTmEHJGdAUSkNGShRx/1w6IE9vPHCZNp
         NZStMmGXpXDI1c5EuxPa1haHVLaEqzo2Q2jEKvfuMXJq75S3ErYnM2AcdjhRyPZM2O7I
         xTKwcLJcr/TJyNX9VK8kIjxhMfzyabMvPFWnftNSZuC5a+T/OOYdNh9nlEsO5FUb4vfM
         J6hFlrpDw9iu8mb20oHpeKQi10LVQkQV3eCAHs1iiHal3AsN2+YgtkhI/bQ3ZgyK1k2V
         Vs3oCVg9Uz0eo1gFDMntzZ2FFGr0IAcz269Jai4GS+o2kH7nS8M+TTe4OGzH12F4XM6q
         ipfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854848; x=1798459648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=nebLtbATf+hT0P9vgbP8Ncubqcdp1d+ujd9xE/JGcPcQSZdNt7ET3YZjL+uyIubuWZ
         H+eJXIqbW2gvsdTJ7/j/jYqogAaUbnFrxXMaOcle2aDqg/a3vfFg7QrNrh200D3q9dlL
         rPrcxMhgUmHbGjgZovzuVXZZa5WXZzmQG7wVEE3O6QYoGRqetuJiNoap66nrnrm/G3wo
         F/VxHHTbI+ul9PV08AmArVQ94As4Ypf3meCldiMoNe+XhJ1U2hJr8S6H9qpX4dspbodB
         5NJHrSSfkLv2GP9wxTndIJolWoMsqdDw5wDxUgl2jSzM8Q+SOISZviAiaERZjyLDu42U
         7YXg==
X-Forwarded-Encrypted: i=1; AL+hErHYkLD6H9fb+ZFlhjF4IJMRi9hi5eLFhToUfRdw0pfK4GUCZsqZJSVu+IOP8GHoaaVNZBaEs+txjIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8WC2ROM9BdV0Hu1mxW7lqMHqEZ313UnHHtDxV5ctCcGV1ScAG
	TUwRL94hyh35rlg0VYqp4O0mTNzFyLRMShlgMnQrgKpAkVuqdysxsfbp4dvfmvvu+naQcjt1Zu0
	KDKm0sdfRuSpdCEr2PC7c+9S8sASmGoW2M4t73edG/PXtA7iMBaCyWDZZ86ofLxg=
X-Gm-Gg: AZFdTZdaUVWjL02dQdLdSjuQifTiaPOBj4V2bIJDiUEUKkFM+0OKYraHav+X1b464Yf
	EMOXxJCm7DryBogf7jObUf+qOBH5uwm3CVTbuUsppdBHkT9skWBKDECSm5w2gezEeGJdcvh5fo7
	CMFODfxWum1aTWyBhk5IXuiGMoZBRQBisMxkOlIJkX3pEfZkknEmpEHjsLebigtwLYxEhmDb6bn
	xvXuXow1xf1joxNa680Oi/b9F24yGvH/pZLBXmS9mLqg6vQqppLjalZDUNLKgSQHm70/UFSks91
	JYxmRnkIiIyPYFShqZBc6Y5TetTqsGW9m+7Epg4TOGVC066J0sHme9nBHAK86OXINz9oe03M5m0
	LnN9Y4PArX6i4q0yxB0FyHqMsUkwAmWPsrR7joZ+UQlfhW8MkGRsNOwtuk80UoK2KKCArFRxRY4
	xTEHJ0bXSW88L3nLDaxHjC97tVQ2LuKVphIOVfvkFfMvvESTCkibit0jDG
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796755ad.37.1797854848388;
        Mon, 21 Dec 2026 04:07:28 -0800 (PST)
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796455ad.37.1797854847804;
        Mon, 21 Dec 2026 04:07:27 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:26 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:34 +0800
Subject: [PATCH v4 9/9] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-9-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854807; l=6443;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=0Gpjtuuma04BEe811XQ9Okvr3TJTSKu6KRve3K+/dD8=;
 b=6U1NjNjc4k3feUJu5+8WEQ1kcDjapAjUVKfDfcHmNe5mVt0VwRSNCplWmYeCKO2RNyN6bZ7nl
 noYGzzSOJIKAc/HexAmIWJVQZthhRxRXaXy53By0UsAGXBrYMQYv0oQ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: JiL9SJSt7n04FF9bPDgkEgEWm5IcGe_U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXx69AiJjOyVCL
 EyP9E3paHidgab/R5oHstkiHIOJk4gfkNA9/fDz2NvM7iOcRvAc3TDJhUDXqzr9uzXFu6Dbr+TZ
 EJzXuqlJz/mWCIIMKCAYP+Py8k3I3y0=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b291681 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5T2LmQxqQQEWWdWuVYEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: JiL9SJSt7n04FF9bPDgkEgEWm5IcGe_U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX9KpWE213XABO
 p3cKnjA990xLtwXEpvRQdJi6oce9E/AChfhgmGoD6uiph1ye9lPaSYFZt0lWu6wSIWtERKeHk4d
 E8jpoF4EaZ+4h1oOu1k25JAxgMY2BAgqObwStzBIf1rMmVxEIpF/ruK75aX4ml9qE4GUhWk2BRh
 Ni0+e2SnZgBjGBWp1EZM855GoIfFkhIcMW2UtFkvFYMcqHSak1evQu/90pRZVeviMPLw3OuTJsp
 /mYQ7nKsDUiSVVDs8Hv+qyyT5GyoWVqM/SPglUQVQz1VtDAzpHdWepJl+Ckbn7DoE9dgNdHDBZW
 twrRczOF/IwDbdz9T9F7xuFGiic9m6NW4Ml3b4b/BbwVesK/KO+mcRatHeWEmyaN+2PLf3d/KI1
 8U3UOXYVlgTqEcxwUhYnMtnZvSavhfamiPHz+Zv9vnaln0pkMDjiBThlTqyIKnDESEVhTRcdxgv
 1lJb2DlQ5o0sbLZWIGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Use nonblocking temporary table
allocation, since a queued request's flags do not describe the current
dispatch context.

Validate the input length against cryptlen, keep original entry counts
for unmapping and release owned tables and views on completion and
failure. Terminate prepared DMA work before releasing its mappings when
submission fails.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Use nonblocking temporary SG and mapped-view allocation.
Changes in v3:
- Initialize source SG metadata and release owned views through sg_table.
---
 drivers/crypto/qce/cipher.h   |  5 ++-
 drivers/crypto/qce/skcipher.c | 71 +++++++++++++++++++++++++++++++++++--------
 2 files changed, 63 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..575cf3ed457264bf43027954ab4a55c3bc4791da 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,8 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned input table or DMA-only prefix view bounded to cryptlen
+ * @src_view: borrowed or owned prefix of the destination DMA mapping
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
index 14c56f082a0db177075be0402ea6ae7537e1b956..4bc740e1374f976055d6f0b68b309077e1a6b5ee 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
 static LIST_HEAD(skcipher_algs);
 
+static int qce_skcipher_prepare_src(struct skcipher_request *req)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	int ret;
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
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
@@ -52,6 +85,7 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -72,9 +106,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	enum dma_data_direction dir_src, dir_dst;
 	struct scatterlist *sg;
 	bool diff_dst;
-	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -99,10 +134,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 
 	rctx->dst_nents += 1;
 
-	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
-						GFP_KERNEL : GFP_ATOMIC;
-
-	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, gfp);
+	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, GFP_ATOMIC);
 	if (ret)
 		return ret;
 
@@ -131,22 +163,35 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req);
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
+					      req->cryptlen, &rctx->src_view,
+					      &rctx->src_tbl, GFP_ATOMIC);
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
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -158,7 +203,9 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

