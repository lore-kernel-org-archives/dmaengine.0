Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956080;
	b=q7M5IeCQ6BDBPgOegIECDZ4NR/f/U+XDU9KuPE3pNRp/ZkoDizG/Wf81SJzZ7dejJQVD
	 VWpXcnKuQIl9+Ej2AzWjQD1+OaMjhpI7W+Hqw260/F6kXSBxM7AZ9qD/t6okqid/KO6n3
	 w9/uADgSUOWILWsmYO3N3+J0gLZ/0wqNXCq8MBYeRpau5xFWqW2atoD57a9HglbXtXEn/
	 7anPTav0W/JMq2H9H5nri5t/q7WGBPFyG0KKzjokWEFCTq237LClBz3E2nWPzIpgT+aIT
	 DVL/VQ03+GhJEla2JD0Zvkn1jgae60fDtvMOE6WVsxDZaamiFxPkL2N7NcONBDOV9mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=;
	b=hH8gu4Oe6ni6CJ/AvO5yAs2Z8UN5MPBJU20/I46jq/+difqbcyyxeVfgsfLfEUrtc7Nb
	 oDKzaD97m1B/2YG6AsYrdFgSf32n78KBSqlencJZdAcUkDIVuApRWoebc/KAkQz7SvlKB
	 N62kJeXzUqDHmW77eHFiD50qvjQ3lrDWsRSPto+ZqZhri4GEucYFm36kPHeynufh5HSC/
	 2R7XtKwQM4Iyskqo7R8OD6RAOCA246Jvi/6N3JT1Vev2mtyPTinq9V6KIs1tcXllxTo3o
	 X0dnHMNDrOA5rpLQya333NeWFy3zn3Be+1yBHMtLn/i6AEqPhnTSbHlJ918EpOVYdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZLvDJsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JoH8hMhw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED40606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED40606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZLvDJsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JoH8hMhw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALPHq3687269
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=; b=pZLvDJsh6yFmhEka
	r/l9YLczirJfi3nn026sUO5qM3pIwuj1/4iRfQ2WpsiCkfQKdGBnet1t/cChLmjs
	lxNS0RgOd1WU746JfaUNH/sALd1PwDuB09U6irwYiX1PabWTN12LZMr5ISFUwfgQ
	a1WZzVqwDUtS86rHdu0wjuE7vQp2ZuFmXgnf7KFjBrJ+B61q4q4AvqpHvedFWEWI
	6uK3obMYrPuLI8uDQ7l4Y06yvpIc0NCurb/LOr3IxJR0TRRSYrRfo79S+PlNZOyc
	oNiS5LByNjzo21JmhWYGlVCYPPH6LWw/TCKA7KTRk62GLR6bZ9O+hwPdcp+QZSZN
	blJCyg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u2x26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:18 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67de1a8a5e7so8078596d50.2
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956078; x=1796560878; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=;
        b=JoH8hMhwY0yKOxSyaOfdaPvGZnB8Tc0uQ00xCtWQCveBxOxhBSqyAcqUG/HENMlANs
         f6G6V23LpAmi+FtP+UF/mLfYGLl4Ay3QF4XV4YT7Y5TInx+uu+oXUK3V91OXT05ZT6v2
         quDy6iEkduI8MT8OxgDr0bxBVOd/UGzsK76587kgZL8qUHNu0N0OyohrAl/yROC5XAYl
         Pq9KLpw4A6Npj/XxQ9swo0PxY7VVOsBwQ57ctDbeCDBbUhKyNmYgEyXO6iub7Y7ziuO+
         QRu7oTdjQeKSeXyVNtZnKSDRarM5PQ0s9OpLx8tHBisJYA4o++K+i7O6VhTgOmdiy7F4
         bddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956078; x=1796560878;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=;
        b=niV16YAFKA5LbeElULEMrvnWgXBxT+FleEG1SOFrBDvBG2CehprCrBnTntDWT/5VuM
         +HliQ3XW1TI8OMcjUpkmgI6MyQj8UhvoP7c9vSUj5uyaJm2C4HtpFEmM/ce6/KBloYm2
         h2ho9q/dzM/bfSWbe6eX0VYihz/MXPhqavb5nKh5q5+YYQHj+uaT2GOHcijSMH1iCO7C
         0m24BtttyIU3AR3fjjaZ7XstPVJL/Cc/H8yu4MktaN3vaM0EWUIpFwXhchoQ+HXeRniD
         XdBiPNEa5ICCEEMKi0qQhy7oUPSuWOEPHHvsLpyQKRaOufTPZmFSvhY6d+noaaCLMkoP
         Wt2g==
X-Forwarded-Encrypted: i=1; AL+hErFLL2SzWGYj4LMuDq3iT215qJLK0pNNF53KLv/2ZR3sydAYJF7MsYb++Xc6wCFs/0p452/5MnX9yWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NVNmIhZldbulaezFq+EM73R5gMCrEwSzMy0xtKt5iLDwtRCeC
	jeDgJoXg6c2madJi7NwQlw3uQAxXwer6YOzI7yHIfrSC2BUctViawFiKu2UFx3rzw/mJ8xw8/fJ
	Ha7AypPJpSQiPsSHIl0zjtaEGsjCsrEoD7XdCzv0gSUrv04WhHISDBKMhyFBYAgE=
X-Gm-Gg: AZFdTZeD1fZZik3B+wzyAvzoc9tceQBa+P1jXUSJGNLBsMDeksM5GL9CiUdUVxZPTnJ
	Cq7PSHXZzuS4ay4y1+PhyQKDGg6DqWaDdOfxeu7bO/+x6OzclRGGZBLCCrMV2cfazvRelZQQBxE
	JMGApLENq2m9MoeRU1vNXsUOuT6IfUD+wakOVSDQTl0qSvpD2Q6sM7nADJvXABXdIG6Ype7E1ed
	isba2wruDTvFiGhG9IyrGdQFn/znbOi5gkfvyWIt9NgUMr/aiQ3SJmft4EpNs84xGLHmiD61tqS
	w5DAUat0cI9JH4+N55bYCJnBjpAjo6HvysOiMqkml9/3pst9Tc/IUtLu2Kp1ACAQE5Jj4HO7rVm
	8vQgJ5N9ivnz35lflFI5x/RN9fXXrxQxiw2YXJdGKJOJs3cH5clYrcQKjnDEvlEphLJbFWXSWdX
	nKGyXHCedpxA==
X-Received: by 2002:a05:690e:43c2:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67df42c46eamr9108142d50.14.1795956077962;
        Sun, 29 Nov 2026 04:41:17 -0800 (PST)
X-Received: by 2002:a05:690e:43c2:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67df42c46eamr9108125d50.14.1795956077254;
        Sun, 29 Nov 2026 04:41:17 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13704236d50.10.2026.11.29.04.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:16 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:23 -0500
Subject: [PATCH 6/8] riscv: defconfig: drop default or selected options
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-6-a1499084d8bc@oss.qualcomm.com>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=932;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=NMZg9iiO5dJoYzGQmqzfU94PtfrAdvj3agalKJbDiig=;
 b=kA0DAAoWgrIluVNoGREByyZiAGsMHT+h75kUdmjqlcuvhnXj3vy6XpX0qOKNstkiCFqyXg1mf
 4h1BAAWCgAdFiEEw8WEa7XqTFtN5wn4grIluVNoGREFAmsMHT8ACgkQgrIluVNoGRFtJQD/drN4
 2AAlBlwHf8JE4M9lxZEweCOi+YGlKdfrTI6G2EoBAL1n1FkgfAVqtfSJVS6DZCqTyNxzBZYFtSU
 ekRuiIC0A
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX3GgGC4qLOJul
 KaVh3dV8VQFEzZeFycn4MyeR5FII1y0x9UiJ/GK4tcXsAF3xjsLZ1J46dL1467xwUhbToupMGwC
 Plr07eFDNawRkOtN4WaA+3mtm7eCbWmcz1kt21rNnjX/06n6qR+AwmfjDWhVE/X6FeOHdKcZvdC
 8SfgwJR9+jMwdLCnbCC7U5IA/V6a9wEVkCXQ7LxFYOr5pZndOxdKx/8Z9KlinHgpZFbAoR8o0E1
 P2UOJKCewVU0Dfk7sHVxNGSV3xcJkmydqmqdO01KRc7bb7goxvuGR0YI6TV1KQjFDuoM49r4bSe
 b2+s7l9QIcSC3DIqv5V7EN/K0FIdkXq7M+972TCTAlL+4D5C1d90HvNCIHEQ++xNY1EI5pEprl0
 fnyhrJJSRPKXY/IvTD3qHdFZUjUBYTCqZWXKJX3trdLTDwfUOzEvDyjbat/966NzjKBcVjHBbsA
 K5tSkztDaNOIoVMrNpA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0c1d6e cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=V5ezuVnHuRvJfUWumm4A:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX0D9wPWj8mfEf
 cylU0Pu2CjwQa+nsNGsGvhMsdFaj1OaoCtnzNOEUqsOBj1RdCinVywTBam0Y2tijs3utGMy63GA
 UbOn1g2FA5zp5SmULoEOTris3AncZPM=
X-Proofpoint-GUID: soBRCbWNJiPL2rK-V52dRM7tiWSVOehz
X-Proofpoint-ORIG-GUID: soBRCbWNJiPL2rK-V52dRM7tiWSVOehz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050

BLK_CGROUP is selected by MEMCG and USB_CDNS3_STARFIVE defaults to
USB_CDNS3. They stay enabled without an entry of their own.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 6733f3fbcb446..38d81e8598b3b 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -7,7 +7,6 @@ CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_CGROUPS=y
 CONFIG_MEMCG=y
-CONFIG_BLK_CGROUP=y
 CONFIG_CGROUP_SCHED=y
 CONFIG_CFS_BANDWIDTH=y
 CONFIG_CGROUP_PIDS=y
@@ -211,7 +210,6 @@ CONFIG_USB_CDNS_SUPPORT=m
 CONFIG_USB_CDNS3=m
 CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_CDNS3_HOST=y
-CONFIG_USB_CDNS3_STARFIVE=m
 CONFIG_USB_MUSB_HDRC=m
 CONFIG_USB_MUSB_SUNXI=m
 CONFIG_USB_ONBOARD_DEV=m

-- 
2.43.0

