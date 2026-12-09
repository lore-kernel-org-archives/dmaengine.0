Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841625;
	b=F0i81PZzr3J0Nqujb5/rzxsinAD6w5B3MIA6H7Bl+HIZAvypXLdxQU6VRt921eRM8ku1
	 6SirxU5VIYI0qToiy61Lfit8rFaEOWcWshiBC9kgUgmS4PTtfejPKELjcK1Vgdx1h9yGU
	 P7zISthVJHe0ifXkTJstEr+k1841K5jivoQaJPqGBxozEYLeEroSu0PC+h9UUHcwvIpht
	 GJLRCnskPVoT3teTmwuU1z6mlhBB9KLbZbgMmmFXQnek+scKaBLZAMBkcjkIT+ftwVzKl
	 z+qoG/lKQ7//9CGd0bGti/ABytlslgjyyNnfrBWkpOlV5ELSv6Kz3/J/gB2PdgjoMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
	b=UTGNdss8Rq+CgXmJK4WTX8HcakQW+pyTT/w/Ekr/Hc1iCnCAORJ76L4lOdQUAxIdEzic
	 vafraBvpJHiQc8UeoXSSliOy5mKzbd5jBDonJWKTVdgLCWHzLsP7tE4bTxuZj9Sy2wub9
	 usL49RTLk3TbDxnsU8dA6VuNXfQVq6CnNZKkj0KTsJwXWacv1lajo/LaHriy/hxVUkJah
	 Nusy4XINgjYzLn0hFfgeIEmdsaeQO3uIskMq1sF2wH/fChet1FJ0aKc3lMGqx3Uw2kgW0
	 Vk5vvo8+PoqHsGZXTBKjoiBTCzQjjTSa0Zdnd7pyX14/l8smcwEr8jPsR/N9Kx+J6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nFmFgskr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5FdWrhU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02065606A33A
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02065606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nFmFgskr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5FdWrhU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fstcs725258
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=; b=nFmFgskr58tPb6lG
	zv8V8qwZt+N1uhrYBg8sbfPMbpeGZHmu43ZuCO+/86wg1k0DzTXiLFHlVI5R+mw5
	bHPVXt4neZaIKFpagTme6/UZhdGnhoJFtiQi2p7xn0Yy2sCxK7JUsXKZK331It8H
	1qHQUHBRVCfcWuSl/JPrL+XtFT1gDQrUnSb11ZemVj+eS18SI3dFdHoTEh9sM9OP
	eO1icQGptQgH0R7vPNqodJDP8/DeQeXmUC/ISNrVv8KyHFtGUgjKe40XnAg7jZzE
	qIOPAEmO5aYl75d4mHXtY/GduYsps4WCipA/I04ZAi1y13q9QoxwlMm8v+5bIThx
	6Y9MLQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a3s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so581827a91.2
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841623; x=1797446423; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
        b=N5FdWrhUY420em60H52LbWc49B5Fpr9l7HgW/Hk44oSoZ+z9Wb+iUpvbmuDhUI8PVU
         bg6Xrd4pa9paLooGddjjMED74wCE1/HOjuvRwdYt2BaKRj67jCEOxQD2+4NB2wSDHHDU
         YlI3tAhNvgf5CeCPk527KBDAVxkMPv8jtB63eIG3UmsBN258QCg8F+FP3ZJSTBptMDrQ
         p5ndRutJI9FtCHPl6YOQ5tHD5p9AUmKslWZXy3xR57F9AtB5y/VFWE8121RjlSoP19tV
         8EuSFrybwp2tODvPgTQgLUTyc0PzMtK7ZKie2BLSJsxp51jKo4aVIxTcrviOSJ6lI5fw
         bVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841623; x=1797446423;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
        b=TdaGU7MxzPMhwxqkKsnqM4wRsal6hZ9w5IKFxt6vCFdg5md9J6uS3IGpbd14TUZIOk
         Qr8qR7vJkM3hISR3bNnfKRIfgbNcpeQngfV9vy0CP+ZBVnPLTYbdIOB1OKGxMZoFXk4+
         67seL1fJyAovMXkSJitK2HoAQ5y79owIvG/EktlEksY77doH7QVGeqyY3/bV9+PU4U56
         rK2A5m/bitjmhPWPeOiCo4JrBI+5OGKRKrvlCfMNCls/z989tqPbLTG5kLDkC7ZRoEcH
         IgL0WZO/Rw7cNzzvjDRJ+cp2+y3zu4pPCKbak6JvIQplgQLm3aYupUwSwClbu6Wp50n5
         GWcw==
X-Forwarded-Encrypted: i=1; AL+hErGcnB+aQSwt2r8K3W2cOVUvmc3Z243tsoAW7iEZsPLEcFO73rF/oeQmzxu+xSofvMxaAuhjTTBGaDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs5pniml4DFz5nimMZwV6K1d2ueZg8BZvmtdNy9eQXWNrN/wQd
	c9pMXvm+yC43FIXYIEl1nYtniTlnJyY9nsF1QllD2Fkc4ItNiPAjRA5PbYK10F/t/fvGgxv+sGL
	QzS9OlCcAwWuJzpVDlmbT3FgymRhW2vPABCD+VwuLq70WP0PcByW+5soKbbxIU/I=
X-Gm-Gg: AZFdTZcHi7H12qbqrqCv6X+Bj3mpYAzL/0LuksjEhewpnySI0X5Xj66Jj39tt67rr38
	DAnlPdYae91Gm6tGrm5BirTORwihgDuCgcn+GCsMf91tCj8pxzD3D3O1azFUEy4GRz1jjRsxSP1
	I2sSoOoLOwhIUouk6Qi67QPI74Axt2e3IlZPLjwktGFENi4yU6EHMZgrXBd10SEs+jV3eUxQGvD
	OzRM1TROiv4GZNb9l59/raoe9cqu17yIH1/xG9JTwjd/TZtBAwPEwmoG50ZyS039tui51yUCmfs
	0oS8yjyAWION0JAKS/VkqPQyJH/ybce3UYo2l+nyjKYG5qqJtyiT8VqUSmqNpNn0vVaHo6SfWCd
	i76j1yGyD96mhHOFWS/qVyJWQ0sincJtVcaMS1c9raayNkS0s7E3lBtR4pt2bwr3NyL9ApH8DG6
	bVWSHVYmObM4oAaWgv6Yyu/vlchQUJnJvdrsB6P/zA6iAp1w==
X-Received: by 2002:a17:90b:4f91:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b86f3614c3mr4095816a91.17.1796841623089;
        Wed, 09 Dec 2026 10:40:23 -0800 (PST)
X-Received: by 2002:a17:90b:4f91:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b86f3614c3mr4095791a91.17.1796841622546;
        Wed, 09 Dec 2026 10:40:22 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:22 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:32 +0800
Subject: [PATCH v2 4/8] crypto: qce: Configure Crypto6 before issuing data
 DMA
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-4-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841603; l=6740;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=KFbFabYBlXieAoHqh4vYv2SdYu01FVjnBcskp1TWQP4=;
 b=2SV1sjZXKR1mjAhQ9ynZiGAfrYV/aZzX6cQ6QnXNK5PU2gpZBLLRk7z6sNge01sHshpJP8awU
 LVSvvccIVelDPY5vpVGk01wZfHDSKgzGq/IeoLL5rNWjPVXde3CCAOD
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: utH8idjrEESP-vScWzHMAyU7n3bX8ur1
X-Proofpoint-ORIG-GUID: utH8idjrEESP-vScWzHMAyU7n3bX8ur1
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a098 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KbmtitTdSrwBaLbM1HYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX/gdsVNj+QFj+
 zmKa0jo9bWKqTTsucJdUMJiWYrduJ2gANlrgqHQNIZ6t1fBjEtIZOfxJ7DWh0bIrkitDIzegkMw
 VjBRkw/XvMJfN77x/ArMAv1c8BHVGow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX6lJ0jtsklXsE
 g9fwoNpg9ItVA1u8n+/IGiPb/xNMGRGrUFkukuvtueauwV/uOi+KErMtiv2PjDzbwwxvVCGkZGU
 ur9s62Ss9A9bc1zOSFrTXW5n/xcC11UJAHSyjp7XPmZuuRNS7I+sGhgh4MTcMxMqFoVw94TbgZR
 V+xEjsKDjkzf2/sEvUHVGGvdzOuoEdbOzgZsFWANKn1Hjzgr45U31JmU31nIAVkbwWF3wWLsIi2
 M9FRAK8sRfbTOxyQqI9SRJ2xdtyqo2zdrv8HwR/hkr1uLN2PqSE+KZQOZwCVjynWCxHvRbDgqkO
 wOYSRru2gExJ3wseGDeeL2U4fj6sWoXC6LgHNc9FMN1DhVpo5oW4MVZ+hcw0juM4cXKeIb/oOm4
 FENLpmwomIABmDqcwjIy/aqGsDMGhSHmxFzSAe8emPFyYlAkMHZ/wfImP6fXsvtPOwrTjR1VE5q
 qu5Dt91XzSol81eu3aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

Crypto6 requires initialized BAM pipes and programmed crypto registers
before data DMA is advertised. The existing request path advertises the
input and output descriptors before qce_start() programs the engine.
Changing only the data/configuration order still leaves the first pipe
initialization after the peripheral configuration.

Initialize idle BAM pipes after taking the QCE runtime PM reference and
before preparing the request descriptors. For Crypto6, configure and
start the engine before issuing input and output DMA. Apply this order
to skcipher, hash and AEAD requests; Crypto5 keeps its existing order.

On SM8850 revision 2, the combined initialization and ordering changes
allow the full automatic selftests to complete. An ordering-only build
boots but leaves all eight selftests pending for 600 seconds; an
initialization-only build does not reach normal startup.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c     |  6 +++++-
 drivers/crypto/qce/core.c     |  7 ++++++-
 drivers/crypto/qce/core.h     |  2 ++
 drivers/crypto/qce/dma.c      | 19 +++++++++++++++++++
 drivers/crypto/qce/dma.h      |  1 +
 drivers/crypto/qce/sha.c      |  6 +++++-
 drivers/crypto/qce/skcipher.c |  6 +++++-
 7 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 2065c46162c217484016021bbe3ee2f2db082e65..101d39f26e1fc054ab1e9be418bbcc128bb87153 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -466,12 +466,16 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 5f17974be28f689ff5e779fb0bdc87ba1c910859..51eefdb96593e4fd03c290fb67af25025e654c32 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -127,7 +127,11 @@ static int qce_handle_queue(struct qce_device *qce,
 		return ret;
 	}
 
-	err = qce_handle_request(async_req);
+	/* Keep pipe initialization separate from advertising data to Crypto6. */
+	if (qce->config_before_dma)
+		err = qce_dma_initialize(&qce->dma);
+	if (!err)
+		err = qce_handle_request(async_req);
 	if (err) {
 		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
@@ -180,6 +184,7 @@ static int qce_check_version(struct qce_device *qce)
 	if (major == 5 && minor == 0)
 		return -ENODEV;
 
+	qce->config_before_dma = major == 6;
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..5af67330b2971fc49a74fcee27c6d27f97e9f33c 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -27,6 +27,7 @@
  * @iface: interface clock
  * @bus: bus clock
  * @dma: pointer to dma data
+ * @config_before_dma: configure Crypto6 before issuing data descriptors
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
@@ -43,6 +44,7 @@ struct qce_device {
 	struct device *dma_dev;
 	struct clk *core, *iface, *bus;
 	struct qce_dma_data dma;
+	bool config_before_dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
 	int (*async_req_enqueue)(struct qce_device *qce,
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 7ec08218f6f08e069f737295ed12ca68aef0dbbf..d6f2fbdd0713d3dffe5b323ec659b7d48450ba23 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -160,6 +160,25 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+int qce_dma_initialize(struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = {
+		.initialize = true,
+		.direction = DMA_MEM_TO_DEV,
+	};
+	struct dma_slave_config cfg = {
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return ret;
+	fifo.direction = DMA_DEV_TO_MEM;
+	return dmaengine_slave_config(dma->txchan, &cfg);
+}
+
 void qce_dma_issue_pending(struct qce_dma_data *dma)
 {
 	dma_async_issue_pending(dma->rxchan);
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..ff2e220a2b914c80e46c4730998685841fd6290e 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -38,6 +38,7 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);
+int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
 struct scatterlist *
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index ce2cd316db4cd9216c033c3953ccf87150ee6a27..9eff0c7442bd800c20968a5cf1801ae4b5fc6d0c 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -159,12 +159,16 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_terminate;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60..aecfa2021b384df2d9c727abde665e0d19e8bc8e 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -148,12 +148,16 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:

-- 
2.43.0

