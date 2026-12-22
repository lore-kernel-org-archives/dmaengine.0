Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932303;
	b=jc3oRNtVFtqebk2NUV0h8swmeo1tgZ6GCeORfqpMdUONYu4DjZ3mAm3TJUrQXSJwLIv3
	 t3GLSOsSkEdC3VTV5rNYWBWK+zwhefFXNRpuYJhGOL2reAHxUOobDboPyc6wJr/qxt0E4
	 8xRgpWD1e+bUun7Jaj981p/Jp3SJRR0j3/2ERcfZhS1Nnojxz3zN3t4HxV3XhbuD7cj8a
	 uMqyMD0ITPqWxNFh0hEiXNElhhAn3vzLbwtQC36RRtjuTN9Rc6VVSN/EztWJhhDY72T/L
	 JJFyPd/z+PDDTXIjvAszaTRwSsIO/f7EkXo069UIXwhKP9L4DL/TaV6pI57Nlz2O4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
	b=T7RCs0i+mMIN9mCN3Fj9u94Qa9x0HzmWTUYLQrJYB7qxUZvAWyQPhG25eGNFygP5YKE+
	 ij/yQgLGVDgs/X8sc9XG5uuuTbijpEt44ot1EQWbupFter3Osa66DcmWyXxMw8fqF2yD5
	 Bw2/4f8/TtpNULDxmkeGF9pPi03jhJB+DqxtUcrV34cU/9Ftx7trmxBiu4NeJB7NGq8hk
	 aNc+88/yqYXTy2pj8y5jYjsYAWI7bd2jbD6Pl9415QJA2jAvkXk5czGu0SmY7skYx6y0i
	 lzSwfP2pePrfcK3kGypUyG6U3ouXUM+/io2vBGGpb46trt9RsCU+xlk9XWSGbW37hqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C7606A33E
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBOX3022180
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=; b=Hkf7eZKw4JtRK/th
	eAYIkOBVwtim1OcjycA5rCxP+owd7w2bRWt3x3FNdbgmYUobDd1718b9nem7lsxL
	AW0lCHzBAsAKb8Ua0FuTjH7jluMnzB9erL7MNrmOLZU2hqa75zu7bh9k7QB/T0cH
	YQJN6ChehntSKHP9GJ8A6r41manKr9C+KgaIiOWKyeRH2B8YKYGGR6mFNB6L3OEl
	AfRYXNQHnyMsYCkObsVbSCSC1K3hpqR86lVFTpmbAEVXibpLQzdgUwA3NmnBtRr3
	ZZI2OTEw5nzYo6ApIbblOxFrY11RgHPU7Qkd/KjaIYE2VaIyvYD2W67rklMsmw4s
	nhlGMg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj2993k3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593a2dso83728185a.0
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932301; x=1798537101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=QLwm7IZ0ahLrl9pqI62eAjEiLdXcI8qtiGvRYI8zkcqB44SQNTVBioJIAySCzRUyNt
         KvBcxqdWfpcWQpyIYiDbfn6uy0diyeLnSQkebzuuIUPkmqcw3WElieXZqmNV5aPIIH09
         byt9DksS9EOboZJnQdu0DrP5RPjjFNHtDh9qdcHz5yxqhdIrOuO0OsSd0WEyE9EuuDyg
         N4LLlQgmqZiaq6geYtFd/siFOmgICfBqn4UG378565JhQhHQ1SqBCkbU48mU+vJTYxUv
         9fRDDNCGXbi/NjqmE/JuN7zE7+gsPQPol4DjjjqFG9/8k7UIMPD+YJ6Y1HiL34f503W6
         Wzlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932301; x=1798537101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=N/qIN7wclSaJ/C0SvC1JMc7YEAaNM5VlFRYqrKf5W4MppnC81hgRHx4VAz9ButXsEI
         2KFPIxG0xMHgoL8s24PeZ1QWFBD+syeMwL6oXN8FnE7ywsPPpTaqk52UCamdp7iZpXHp
         UgALiUCdJTaA6X7mdHgSGLuxMsiSW6bww9Af3jx8h+7vFKqWIDkjQXJW16ilS4KuRP/J
         NQB4steWsUIvKguduDn7WObCg6yZ+IU+LGJLCiacXE8Us10CSOf/C8CYMkXnyPN0zrXG
         gKK3i39aBseMpc5U4KQ/2mywQIgx6c019c+uCKtGbehkSspTVEJfW35n3xLDpvT6C0gP
         LGrA==
X-Forwarded-Encrypted: i=1; AL+hErErAVAZjoVD8nTE6ZhSlWIGVFNyOI6zqNijMKppthZtvUV0VdO1hDSghTGUBlh3QnDxxBZRKqyTSFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVCtXVzbLeAGmnB5StcVFf832Doh2AoXWobFPzWKEjcpQFTiAS
	x+ctDVALolbtrgZXNIv2T0t3t2EgpkyPjhu3j5Dit3MibZmJBVEnoyB1eyZRMY6naj6TxEMEw62
	Nsy+S2T97nvbAjVzkMNG8lkpuTF/nfZFD41e2S9mQuTQfaG76nn2O2chkr7AjtU4=
X-Gm-Gg: AZFdTZexVc07BW5GeivhdwngcKY7iCQsPObjvXVK6e8kLzC64aJhfhd7yl9VoYr66yC
	gF3wU2G4a3NKlY9tBOQCku2RvUgC6Nm4FUWs7bkkvOuZJEfHVJ3E/sgAsdYXcOl2Tlbx7RxMJqs
	oMUTvPA8a6n3w5VQD7/Fx1Dlx2KKhjMDf+mOEqulAH+FtrFwPDSTmTIx6aE4tZB7PY59/XNh3xp
	CbGfGWik5NaWTucxeUFVx7W7uHuDy1sxPPRefdNupWjlt5C2ZfjQjF0NbXlsXL8wORuK5nO6yIE
	bAyOqKnUiGu/ITqFtzz4Ap1SV1qQfWXcab0+NeudlZa7/10/gzTC5WY66YoXahYSYTTLo2del0w
	eHYHP1Q/ceAxfUwKyBiqYOKrwu9aA1nhJ7dvs7dJVlFfQqCXveppYTSXoh0wQexkoc3/WrpORwV
	3SUoKxEcYRUGAagtIOc7W4oRYEdx47mIlvW/7AYnqK9XB+21q/yg2vcYhO8lLvnPZv0Wn2Hl5TW
	JT52lkEv3Ci4A==
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224298485a.20.1797932300681;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224294785a.20.1797932300233;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:16 +0100
Subject: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX8qTgvxLQpFMy
 6kLVx2lIEkkwB6y5qU7c4aB48d8kr73DTdjoXxmfm2d1SDPRGPCQeo0z0jAOz2VIDdvKkbVhlBj
 hsSzwB8qr7chPAvdFpBpwpJrpzSsJlM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX2iEH79Ie7poa
 yALWeoLdaTa/NQKgAmRMFgZkW3MkwBE0lHTjpdo5qqzXjzlLIho8RlTdMaCF8Wk+wiFKkBNwqy9
 HGP/oK2U2Xie8aQyP350AsUQML3rrxEmZVuOKVbtwyCSFd5bSWj6/gEt1XpNITPvGeHmBNY7ZaC
 +wRlWv2RdxEMtpAY4bnrhVqWH/Tqu6Mb/iTLjWnOSwKf4q0fIwAY4XLOY+c2eb6100Hr0EVdO4A
 vVWK3MI/U0UNG+cH5UDLHk4sHk7PaCA+Bn4puevTnSUmzyYBZlFNq0+b/Io8NdXdDnu/55d73jT
 5vHMwQ9fM4EJ9UsqcalnOR+ZpAcOaaG6mHeeDfxjRsCYHxNTuyF0Mz0hdaVH6Px9FtUjL857lKX
 lRGqh1u1hO2S8TcgfFCh2E3IPjRnVV1SHr8hBIRUBGcQJk9oJbBo4/C5ofChyvrlFsY++IDc9jJ
 UuaZsRKj88DHIPIhCsw==
X-Proofpoint-ORIG-GUID: FHneyy2oFRSLynhVoQBmcRUZw88AU2TE
X-Proofpoint-GUID: FHneyy2oFRSLynhVoQBmcRUZw88AU2TE
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a450d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=y-jd3142LnJReRIkJPcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

qcom_smd_unregister_edge() disables the edge interrupt before removing
the rpmsg devices. A sender blocked in __qcom_smd_send(), waiting for tx
fifo space, relies on that interrupt to be woken up, and so may wait
forever, e.g. if the remote processor crashed with the fifo full.

Clients serializing send and endpoint destruction with a mutex, such as
the wwan core port ops_lock, then deadlock on removal: the sender holds
the lock while waiting for tx space, and the client's remove callback
waits for that lock before it can destroy the endpoint.

Close the channels and wake up any waiting sender before removing the
devices, so that pending and further sends fail with -EPIPE. This also
notifies the remote side, as on a regular channel close.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/rpmsg/qcom_smd.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6efe41..c6f104cf3f5f 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device *dev, void *data)
  */
 void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
 {
+	struct qcom_smd_channel *channel;
+	unsigned long flags;
 	int ret;
 
 	disable_irq(edge->irq);
 	cancel_work_sync(&edge->scan_work);
 	cancel_work_sync(&edge->state_work);
 
+	/*
+	 * With the interrupt disabled, senders waiting for tx space will never
+	 * be woken up. Close the channels and wake them up, so that they bail
+	 * out instead of blocking the removal of their rpmsg device.
+	 */
+	list_for_each_entry(channel, &edge->channels, list) {
+		spin_lock_irqsave(&channel->tx_lock, flags);
+		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
+		spin_unlock_irqrestore(&channel->tx_lock, flags);
+		wake_up_interruptible_all(&channel->fblockread_event);
+	}
+
 	ret = device_for_each_child(&edge->dev, NULL, qcom_smd_remove_device);
 	if (ret)
 		dev_warn(&edge->dev, "can't remove smd device: %d\n", ret);

-- 
2.53.0

