Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841634;
	b=AHx2FxNNUgUwmO6W76nX+AuDQwjLAl+uEWGhm4NbzT1AShz63BtfxkybmWwLnum40VqQ
	 7YaHSCq4rRHRjWbbQyM5K4B5YI/8LL1ncnUkGosLVj/Q8+qA6mivvYtdjYqsXaxf13KPK
	 s1AmByrjR1KGhFewIBXKP51wPUw8yikvjq6MB0UnShiHc16refakgD/qAL5b+KuMgfmVB
	 Ttt07h5jblrtghz64aK9mkp0xnn41HkuI7VtTGVnfWViY9Qo4YO5LUzIRrxRIZKeE2OsQ
	 MWYutRyqnNMRtgGdUwzgEp71xzPCLjOTcd3eJVrEHSnqM0wuKpgHWG1Ujy9g6Z73TjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=frEZbJOMfudv3nWq6HuQzT8vuGtqHhgnvssOVvf9oAw=;
	b=vsuX0r2vaUoP7f0Y/+nVtmDd4y1eNfvRExcHBqfTft9c+2+6yvx3QPPtIaaKgCGMobLB
	 eVo3xeubewbF2YvUOLuXdZM2uUg8q3NT1u89PDGbT/BUdR0F35mednan3MlR42i1BAX8s
	 W5MxGEQMnb54n+Lo05u3SLMLiHlTdSjV52KhyI0dnuRQOPz+qvYAhJwx943vcyhhrSOrM
	 SjakhUhF16nPyzyBMsG3kFWqcOO1gbx4LQd+VtdlFtgBmsa6TLm0/F7L6cv4jkhQ221Ze
	 mS19jmMbnV1VuFEnNE6C2aI7SJUMjJrundhhFjXplF6Em4ultkKLdJf1fPs/SMNDomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMQdiooi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j1/OrkLg";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B5606A681
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161B5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMQdiooi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1/OrkLg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj2bM218841
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	frEZbJOMfudv3nWq6HuQzT8vuGtqHhgnvssOVvf9oAw=; b=LMQdiooiQeSQMTIr
	Jl9w50VjLRirdfKGGubDms1FqBnCVSFBHjaxSWmcvkyKWp7hXiySa9ZEZ9wDMUm/
	zu8Vm4Qys+z0ehVf2YRakLti6ZayQkvoeIDjedUhXNm8FgF1gBvyOmnLHA0YkDPT
	394HUSB2/P2FHye8QMuaBNpbqtHKhwBGw9rqbteahYKE0Aloa9iKy2tc9MUWg2z0
	EghA+ZS5wXQA2I10PnL72dlzQR2ewHPQxuB+kDqeNcCaq+QRFzjaN8FQDcBmxy31
	s+UNu6nQuwLMLuVs0ZiLhbmC4pjwSwAj10Y62vViHUYJCaKObqSb9EZMRT7tlp24
	3c6OoA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqh5hg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso1689097a91.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841631; x=1797446431; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frEZbJOMfudv3nWq6HuQzT8vuGtqHhgnvssOVvf9oAw=;
        b=j1/OrkLgmZuDxJhZb7ntr5tzzid6Yh/6xKHkE0/iAUzA0M0/3pqAhZivHK1edERy8m
         VZIe/RWFGwoHuuifKJkcWSGKS11yVnoZGMP3P6Oiqjxrgf/MtrJLr2NdAbvXMH7PLyix
         yM4I+N4APLxvA4c5L9Z2KxhzA001vC2D4Pjvu7Yef9TL2rNG6uvTr8O4fGvKnMfEMG8o
         2nUZCE0uXB2K+OVNaX8tWo8Z4zNdsFzdVrjTrQLujILuwfQU4j4A2dqrcEkPqIS7oX8i
         QHWKQQVk5iA38yNGOyWJnNBXR8w3vU49PNA7Kh9n4HZK5+I+vY8Ew+zM4VjMmzNf1UWm
         VY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841631; x=1797446431;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=frEZbJOMfudv3nWq6HuQzT8vuGtqHhgnvssOVvf9oAw=;
        b=Gh91VkAusShpYPzpjMXQbItxWDKEDATy+RT5MgKLzSrySfb+4pNDXX+1B8q9wk1VLf
         8f0qarEK2H8EG1fOBU2fDUEMMkXm9hBjc1YXfSlHaAIXuIB9BPVIXyg3yFgR65GvJU5j
         QgqvH1bYdeZyApnkFzFOxZKKFBHUmDkmlGWME68fqbbeTiq1MD+WeeouvdbzE6gtZlot
         sNNqpm88s153kLeT3LzhsRgw5SaVLkUEWyTMleYzlyFHowTaJv5d7rsY3J5kThKmVbEN
         ZjuZr5/9S9A0pvYYpQFrslOk+Jjk4FonAiyoIkTcKEwszM7RK/gEK0cHFCOch6WwEbLP
         SEaw==
X-Forwarded-Encrypted: i=1; AL+hErEDq9jrtKMC4Qd/yEX3X4bGVzxHkDdWYyQ7Z3iqRCfeK3nGOSZS5/QU7s9NrotYWrOPxLkq8GMN98s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmPacEEmFJszwnY6fkDN6H0WGmKvQyz2IxmKJXNdVa+ArNqiow
	DEuQb/JnzI+1+khqgiGxjL90KS/otAvzmS3/JDKvz0IsaFYeVkOqMuygS+J3SeLji5+x+ikqHvX
	5w/QdS/7jaLIV+51SLsVqNkbaOOcnH6NRJEupVWAwBmJFzb4AF2FqtOxz2yLv73s=
X-Gm-Gg: AZFdTZcIaaLl/67tMA0wMlulwvfFgdWaAD7d8A90vmF7KgbP7xEskLXSPyIjJBWEp2V
	PBUTPV4mfrZzEbxRoSz6bAClCUDU1ikpj3ZJPJzQGp2V4klqLuiXXf2TueR1Wz127YCFJkjCpdv
	eccrDleNFThv6y2S7zDRfPfwYGrOWvQ2eKwXZhsZkz46dTFy7EaS56BsMrE4Kbcfmz+XJAG0RWj
	4Ag4x3IWJZA5h+5qDK7ocDrz8az7qwBV7Jxs1qFKGNVQnAAQpkgx5VZsHgFQze+jRka9k4Amfzb
	8GdCN3IjvOuUiUIfsTQBwFwNTqGRfevMMfhT0fyT0cz2FWYRgVIw+xxUdq0OsmFQInaC+8NKums
	W3HOwWrGNLbBsk3oYdm0gLEduOgl1793LHlqBFCf8aeL0RUi0ZSqMnBagA7G2128yLoCCjwbiR8
	c7k3o8SK7UiApb1MWvq06tHiFf/mDDRJLHvXx805DCNmIKDQ==
X-Received: by 2002:a17:90a:d88c:b0:3b5:7d1d:8847 with SMTP id 98e67ed59e1d1-3b86f5512femr3807771a91.52.1796841630439;
        Wed, 09 Dec 2026 10:40:30 -0800 (PST)
X-Received: by 2002:a17:90a:d88c:b0:3b5:7d1d:8847 with SMTP id 98e67ed59e1d1-3b86f5512femr3807739a91.52.1796841629806;
        Wed, 09 Dec 2026 10:40:29 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:29 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:34 +0800
Subject: [PATCH v2 6/8] crypto: qce: Bound AEAD input DMA to the programmed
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-6-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841603; l=8973;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=VEEae6F7UnqpMR96s960M6TiXIe1TnAwHp2WsS4O9aE=;
 b=ZOoujPZNRn5j/N4EqEGzpDk3j8K3E6jqm7l4Z8anTG/xpswPqki68WQvKUcsUoxSFt2qPnSIg
 J4mFsIVPUfHD1LcqS4j1Y3H0nHSTK2Rtb3bzpMDmlluGWmJnN4KLI0I
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19a09f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fHwWd3JgzOO35Sof7MUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: KrMFfrhgo3gGUxvFQJoKoMa4Sr4D-ibz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXyavUmqRYVkzd
 Z9Owdksmaedm6OiV5Xtnu252S5daEffwwRVn7YEQRkYFfC2v/GMOEqKoZDWbKyS6oDwQs7VQb8K
 KCSLKXaoR2wEWV5ePNIJvdL/CglIUPA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX7hswytcakWtP
 Elk53TYx637V69Hdk6fuCKOofbB9kkGP6MadNPPdwgZyiig79JTK9Gh2offQmzKohdb/qzf9BYt
 mjjbaOSr7qaJhwZyc8sdSfBrCY0m5HuP6hGzuEl/RTzSE81M2a7eiZ79EfcvVjLR9BMtDG5DJF1
 Psq5ZGb0buvKt0PJKhYLHRC8XC4hvxp6PS2YiTIRzElOezRokznj5p4Mt2FsyekPiZnbfvOimKL
 mr8NvtJyFbAQs2dBGiyMU8x0OlZOFfAFU+UFOmteT4S0s5SBo76leKWjhgNddwGcFeyGMnwwfsI
 4JO4L8wzD3OVhEpWtF9jTkH72M+UfhdZ5Ipv5LoCr9pW9EXj+HjMINbymqNTLhIv2zTxVDLwzzX
 B9+DQYC7dYfOCz88zLyjNofELJHaFVDkGknHfFaIByYd8Q8dVBT6Aebln+hxgVeChdSlDyDQbsB
 Czv2I9lVjVDbaxHJvLQ==
X-Proofpoint-ORIG-GUID: KrMFfrhgo3gGUxvFQJoKoMa4Sr4D-ibz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

An AEAD source scatterlist can extend beyond the programmed input, for
example into space reserved for an output tag. sg_nents_for_len() counts
entries but does not shorten the last entry. Mapping the list in full
can therefore send excess bytes to BAM and stall the request.

Build byte-bounded source tables for separate mappings and derive a
bounded input view when sharing the destination mapping. Include the
input tag for CCM decryption, where hardware consumes it, and exclude
it for authenc decryption, where software verifies it.

Also bound zero-AAD in-place CCM decrypt input before assigning the
source and destination lists, and reject nonpositive source counts.
Treat zero from dma_map_sg() as failure and release all owned tables
and views on completion and on preparation or submission errors.

Prepared with assistance from OpenAI Codex.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 138 +++++++++++++++++++++++++++++++---------------
 drivers/crypto/qce/aead.h |   1 +
 2 files changed, 95 insertions(+), 44 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 101d39f26e1fc054ab1e9be418bbcc128bb87153..a42e29750182ad43e8b487868856cbb82418de94 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -48,18 +48,9 @@ static void qce_aead_done(void *data)
 
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
-	if (IS_CCM(rctx->flags)) {
-		if (req->assoclen) {
-			sg_free_table(&rctx->src_tbl);
-			if (diff_dst)
-				sg_free_table(&rctx->dst_tbl);
-		} else {
-			if (!(IS_DECRYPT(rctx->flags) && !diff_dst))
-				sg_free_table(&rctx->dst_tbl);
-		}
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
+	kfree(rctx->src_view);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0 && (error != -EBADMSG))
@@ -291,11 +282,40 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
 	return ret;
 }
 
+static int qce_aead_prepare_src_buf(struct aead_request *req,
+				    unsigned int len)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct scatterlist *sg;
+	gfp_t gfp;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, len);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+		GFP_KERNEL : GFP_ATOMIC;
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+
+	/* The last entry may include tag space or unrelated trailing bytes. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, len);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+
+	return 0;
+}
+
 static int qce_aead_prepare_buf(struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_aead_tmpl(crypto_aead_reqtfm(req));
-	struct qce_device *qce = tmpl->qce;
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int totallen;
@@ -305,17 +325,11 @@ static int qce_aead_prepare_buf(struct aead_request *req)
 	sg = qce_aead_prepare_dst_buf(req);
 	if (IS_ERR(sg))
 		return PTR_ERR(sg);
-	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, totallen);
-		if (rctx->src_nents < 0) {
-			dev_err(qce->dev, "Invalid numbers of src SG.\n");
-			return -EINVAL;
-		}
-		rctx->src_sg = req->src;
-	} else {
-		rctx->src_nents = rctx->dst_nents - 1;
-		rctx->src_sg = rctx->dst_sg;
-	}
+	if (diff_dst)
+		return qce_aead_prepare_src_buf(req, totallen);
+
+	rctx->src_nents = rctx->dst_nents - 1;
+	rctx->src_sg = rctx->dst_sg;
 	return 0;
 }
 
@@ -327,6 +341,7 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int cryptlen;
+	int ret;
 
 	if (rctx->assoclen)
 		return qce_aead_ccm_prepare_buf_assoclen(req);
@@ -335,15 +350,14 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 		return qce_aead_prepare_buf(req);
 
 	cryptlen = rctx->cryptlen + ctx->authsize;
+	ret = qce_aead_prepare_src_buf(req, cryptlen);
+	if (ret)
+		return ret;
 	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		sg = qce_aead_prepare_dst_buf(req);
 		if (IS_ERR(sg))
 			return PTR_ERR(sg);
 	} else {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		rctx->dst_nents = rctx->src_nents;
 		rctx->dst_sg = rctx->src_sg;
 	}
@@ -397,6 +411,27 @@ static int qce_aead_create_ccm_nonce(struct qce_aead_reqctx *rctx, struct qce_ae
 	return 0;
 }
 
+static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 dma_len = 0;
+	unsigned int expected = rctx->cryptlen + rctx->assoclen;
+	int i, ret;
+
+	/* CCM decrypt consumes the tag; authenc verifies it in software. */
+	if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
+		expected += ctx->authsize;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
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
@@ -408,8 +443,14 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_device *qce = tmpl->qce;
 	enum dma_data_direction dir_src, dir_dst;
 	bool diff_dst;
+	unsigned int input_len;
+	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl.sgl = NULL;
+	rctx->dst_tbl.sgl = NULL;
+	rctx->src_view = NULL;
+
 	if (IS_CCM_RFC4309(rctx->flags)) {
 		memset(rctx->ccm_rfc4309_iv, 0, QCE_MAX_IV_SIZE);
 		rctx->ccm_rfc4309_iv[0] = 3;
@@ -441,7 +482,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 		ret = qce_aead_prepare_buf(req);
 
 	if (ret)
-		return ret;
+		goto error_free;
 	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
@@ -450,21 +491,34 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
 	if (diff_dst) {
 		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
-		if (src_nents < 0) {
-			ret = src_nents;
+		if (!src_nents) {
+			ret = -EIO;
 			goto error_unmap_dst;
 		}
 	} else {
+		input_len = rctx->cryptlen + rctx->assoclen;
+
 		if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
-			src_nents = dst_nents;
-		else
-			src_nents = dst_nents - 1;
+			input_len += ctx->authsize;
+		gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+			GFP_KERNEL : GFP_ATOMIC;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      input_len, &rctx->src_view, gfp);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_aead_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	if (!qce->config_before_dma)
 		qce_dma_issue_pending(&qce->dma);
@@ -482,17 +536,13 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:
-	if (IS_CCM(rctx->flags) && rctx->assoclen) {
-		sg_free_table(&rctx->src_tbl);
-		if (diff_dst)
-			sg_free_table(&rctx->dst_tbl);
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
+	kfree(rctx->src_view);
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index efb8477cc088712fe73bf7e700c206b6b9bee8ae..2f7fc6b5cdd9111b562c765c3b4898397a6d754f 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -35,6 +35,7 @@ struct qce_aead_reqctx {
 	struct sg_table src_tbl;
 	struct scatterlist *dst_sg;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	unsigned int assoclen;
 	unsigned char *adata;

-- 
2.43.0

