Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296532;
	b=L1ZDTqd9n/e6/vITZf7rkr9MKy/Ibtlz6yFJp4fLzWMfdUHoJlmyJKBIr0fCAvG5Amss
	 zp8DPiYORjbXkHxRyM7gfeTJrnfZteZTV3GkqrJOOPrH5vFUr0w6dzoXxpb0qAqpjIPZm
	 1mIg+ZQoNHDaZi2w+uA1yunvpsRBtmFBscgufCE5tUQNPCYEzE6ANxVtITCZ8gmnBto/d
	 87nPV+17KpiAmUbqs08lXW7G9mFs0Hht6/w+1cyi8U7R3RCPzG2Hu8i2bZj2fr4XrktgR
	 4EnU64LcCyNkSqRxBkyCep4IfJiL/2AsaqsreGON3UaeuAhgXvccTtmnnytjTY8jmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
	b=D6KY0WEtrSBXK+l4mSZ2dJC16/KJ+5gZgHNXIsBig2ILnyBHi/8w7LZ2/viMJV54cwO2
	 1gq9I26pMREpTfL2NJMvncvauIHgBRD0tlfPW82DRSyXwZoG+/i6Mv7B95t0Ane8Y7l8X
	 wvDHAKZrxiLII2zjHAH+xamXfsRA85Wrk2HrTzXpayU4QNWJrZSrztSCDxW/P4WTKAT0W
	 LfjMSN2I/An+GEOK3Lgl4+LNy4Nz2zxLG2HmqJBRtZFgg1sYtsdEa3eCIBXJHDC3jS7+U
	 G3GzyG3V90R+M53AuDmkY93jW6wdshV61E4i6dGLTFbhZ2YbPGdCwcJaYrpyLTM24fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xk1wfAF0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PON05x7f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2336E606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2336E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xk1wfAF0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PON05x7f
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6ItC1623403
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:02:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=; b=Xk1wfAF0ojgGF+Qk
	G9Mvr0YntwrG80wylLEI2Wuojf4whB3omo9aA+S+Ea/z6iHhhZLKQ4BNtExBg/H8
	KSR+EfYyBghbJ0qiON5r5IH3KGjlw9jL2wW+91lJ3w3JAJeTEL8GNki7LwzaPyge
	yoVZJabmEq6pSjDSl8HQtxx9dTtQH8DE25uu+UwvesNkhxNIOK+rPed2tYg4aUrH
	MORZ1ZZ/sJEQkeE74OCPNyfUzJCogmckwlFvPEc6r+Z4L41macEdk32EYYRFadRe
	5ndEYAgLJwozXLocFiqaXZ8tvKAgpYJI4R0w5jUz3IozlOyNmXNlsV0lKTzDHCoT
	Y7ovsg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2knmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:02:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso137843a91.0
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 17:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296531; x=1797901331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
        b=PON05x7fdR7kEeNFH3pAfkdIhaM/lvbLia8mPJjCnUoJgT77hqN4HIlUB+64odBBwA
         fVeSwe8ah0Otrwc+DbWY6RPlMQUsXhPiwnoE77pWAginPwya+b1qgULT85v28NmBNMIV
         MJu2pXMp2fDE7YBnk0K2M4rc4vDm/FpuOh+Ot1dXvdaWlg3t8BUCOwc0Fp/5hX0Xkvoj
         lrLt5qcmcYv0IF73gtB72uU3puMPGXuDqfdpE63xNYKkfpsoA2fMLbSZnvDNWfIuGCJ6
         Uz5G0tvJYhP/IK3rl5Qnf76yZ8153MSreOn0uXVGSQeUyNTHt5lzudpDKi4Uml86XRVi
         ZyDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296531; x=1797901331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
        b=WdUjQgaUwFvdyNWHVIwunm3psseLxX/XmVvNZNaTkgFz4iVUT5pMes97UxDsUJMH5p
         mX/hBkyH1RsAL//6OL/H4NfeVorKZcY2aT8TmX2dsALWEqn0GfNIua6SgEkT1leKx2WP
         BfBtfFy0YCsu4ZxfR0NHAUoAQfpc+zABq9HG9PU017f1Wx/e7doOoFDMPSrgNnavWBry
         WxpXAjnhOkWZupi0S/9Ej9UJZIBW19yOJ69avhhOMwvRMlaspPS1JHp10EpSwjoWstBI
         uVNp2uYCx8y5kxbevYJFjxSQqiI3ceNhO2Qa30Y6yh2WQYeKFBnhoFs2ru7ghSsuaWj3
         mRgg==
X-Forwarded-Encrypted: i=1; AL+hErGz6gzHjcwriTcNgr13+TB91JaNPpwMm/hTVna4SIHLOIlwvfNDM8LNJ2VbhajD1osT2ZXE/Y3AUhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKSUXkPH0YCoRTIKOafiP8KB/sdigrQck/01TZYly5Xecj4WLy
	Q0+aGDgPgG6b7W0ZKxwKlCGKjDHKRtgAYsB+KzfiHx2hPXPwQPHQaIsrmsDu4twkyrJ57ghbPth
	pM/smy11XTLqNXQJ2ihnx1OrDFPI9StnOTuTjkQRnj4H5Y+d0Q+aOKHvG8xI4DF0=
X-Gm-Gg: AZFdTZfLmAVU4SHLHxuKeTyRtj8vQk12g2gamhdTtmTtwX635UFwkSCiWdWV9Lo8lj9
	7XEYS1wwBb5qFv/Y9HxQvsuEqfmGTCT6wUOC3RP5NvH8pIQBwXT3BQqLI6pIAZn6rZH7wUNppng
	sccwpv28UwrqB44QSUNcoxAW2rQ/nMBjapi6JbbBl9C69yymD6JuBXNqL3uPwzYMbGTnlElItn1
	ufA+4IAnYu7hhA0+pN9VsvPhMG/JjMn/hwZK9v1ldmWReU7L3SktkhLfbgbwrgXwpF9EYeNEBBd
	p+f6kU37kny79Q6FOcUP77U9AQf3T4ggoWhiNpf+PcY18anipf3U/suQ/MhvAVwEugaEDx7syda
	ze5phJOzdL8x6cRoyTRzOp88qGw3/qkNaSGtWSeTjh1CbMTHNfGwHppCzKAvMYfR6SM6jV82iIG
	57NC3hICLynF/sCryCYWGEQghbzErJy+UuZQZHZkwrxXnQQGy5yQ==
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr5817575a91.4.1797296530636;
        Mon, 14 Dec 2026 17:02:10 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr5817522a91.4.1797296529786;
        Mon, 14 Dec 2026 17:02:09 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:09 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:23 +0800
Subject: [PATCH v3 7/9] crypto: qce: Bound AEAD input DMA to the programmed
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-7-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=9390;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=OfZBarljVkyGFnN0+r0YgbQ06fpOkjhADgk0HfsT75Q=;
 b=NgVwbswvNfH1eVkUlQqNqoHV4qv71w5u8wq6ZYOHoCRQoPsQSMTTqVkq86Rsd1giwJbsFpdjQ
 kU9Gzcme+nKBMlxo/ckxHczYK0wX1PKCVJF+Ozt1rVg2IkFHY2mWD+x
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b209193 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rb3lal8luiK_P-bRNFcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: VuFMBXtY1oHISobqojMqneeBFEsuGUp7
X-Proofpoint-GUID: VuFMBXtY1oHISobqojMqneeBFEsuGUp7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXyKaDrWeNGjE2
 GA4jn9MwXkHyCRq0JVvkx+bQmpsFWjyUHqFMLe0KbHAOUwo3ietfnUSkQFHNd6x6j14sFUoIkiW
 h2J6MIRbmULJjKrWy/10rcBi5fWoMcku+3HOA4Afxev753EHoVceRLYpEuxIDIWJapjENxm+1dG
 ry9DPnuTxmFClEOR2ZGRXHaekLKf7HXOv+QKILSX2yR2JlFGKVLJyW+ECsXjd+D9R8XdQCVsnng
 NrvFt0qVxOxg1XM14ERkYZULaCYgxKYdHgLI1OS5Nu2cCq5HUOPtPRB481KJsWKZjfSTKSq49KR
 WE7rNaYdi5azU0o+7N4cc2fFDi4Xt7i3jzszzvYnrRbnWMYW7uqW3+M7wk2birStkL1Dy6Sa9US
 oNv7BrlUnUSoXLZR7fU2C/ySmKN4kvrleXqeYxfYEXU/5aGejqgKkvzvkFpTdMlsBHHJi71I7A4
 Brw3EfDTEpFHe3iHBVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXyZ90sGaq/yMJ
 W7Bx60oxjwGzIshTJuUwqGMZoDS8fiXf66lYM4NmM/iJe98i/MFetIBX72ej0LjkNCxKUPQZwbL
 jZuVLR+fo+uSkXqCXq/DqrtZC0TzgBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150003

An AEAD source scatterlist can extend beyond the programmed input, for
example into space reserved for an output tag. sg_nents_for_len() counts
entries but does not shorten the last entry. Mapping the list in full
can therefore send excess bytes to BAM and stall the request.

Build byte-bounded source tables for separate mappings and derive a
bounded input view when sharing the destination mapping. Include the
input tag for CCM decryption, where hardware consumes it, and exclude it
for authenc decryption, where software verifies it.

Keep the prefix view in a separate owned table: CCM associated-data
preparation can already use src_tbl for the parent mapping.

Also bound zero-AAD in-place CCM decrypt input before assigning the
source and destination lists, and reject nonpositive source counts.
Treat zero from dma_map_sg() as failure and release all owned tables and
views on completion and on preparation or submission errors.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Initialize SG metadata; own AEAD views separately from the CCM parent
  table.
---
 drivers/crypto/qce/aead.c | 140 +++++++++++++++++++++++++++++++---------------
 drivers/crypto/qce/aead.h |   2 +
 2 files changed, 98 insertions(+), 44 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 4a724c3d45f3cae653b4e1bcc37852265e6a5eb2..99c7a2ea68b98d694351634cf46843d5257863d7 100644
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
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 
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
@@ -408,8 +443,15 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_device *qce = tmpl->qce;
 	enum dma_data_direction dir_src, dir_dst;
 	bool diff_dst;
+	unsigned int input_len;
+	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view_tbl = (struct sg_table){};
+	rctx->dst_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
+
 	if (IS_CCM_RFC4309(rctx->flags)) {
 		memset(rctx->ccm_rfc4309_iv, 0, QCE_MAX_IV_SIZE);
 		rctx->ccm_rfc4309_iv[0] = 3;
@@ -441,7 +483,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 		ret = qce_aead_prepare_buf(req);
 
 	if (ret)
-		return ret;
+		goto error_free;
 	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
@@ -450,21 +492,35 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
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
+					      input_len, &rctx->src_view,
+					      &rctx->src_view_tbl, gfp);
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
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -476,17 +532,13 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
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
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index 5e923db889b2f8bf625285b4c29af1bdd1724738..04a7e6ae6b4f5dc7a6780896b95dbdd42f70f983 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -33,8 +33,10 @@ struct qce_aead_reqctx {
 	struct scatterlist adata_sg;
 	struct sg_table dst_tbl;
 	struct sg_table src_tbl;
+	struct sg_table src_view_tbl;
 	struct scatterlist *dst_sg;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	unsigned int assoclen;
 	unsigned char *adata;

-- 
2.43.0

