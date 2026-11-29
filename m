Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956044;
	b=Y5LfgymK28hRpi1Y/Z73wj+NOG91Z6CtVAa1pSuzsIF8PhjeLsvx1LCjopQb2hzOhwJA
	 pHXdN1oyXCKlo58AaDiCjfGDrv3AMt6t0AS51dMMYHb2weCVguMIqjkZjunkPBUPIXvNf
	 mA60TDkjVCyjdqgk34xSeYVpWAy18dtxCDQwNvi6zj66KslPSz+TyE1fdREuturidi7xp
	 MRmviVszgmAnhAqbDgExpE6JXbA7Xa6X7REed0IVhoTNH/FCsnoGcGmm763HLCzv/f9Z9
	 +fPsdm3NvoGq4W/3q4DdNqCdkeuJKvq4lwsAvUYpf/L7izwkP0rtmVdVKSCkuhKK+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VS1qLdDlF87GCZCcrKTDg/Pt/iz+SnzF5pTCmmY/fPA=;
	b=tkBd2D7hV9rjulILbHRGArYSBx31MmfKUOca6wRWSTwDIPuKp12ykZyBjIqqajLg4DpE
	 Ai0rqbUBuWLqwPCEzCB3iK9h/LboyDlWwAsM2ROY9oAXRsFcebNVG7rVAdUWSe5Pn38OX
	 XptprBobDMgoy4M8xmIUCRNGDAdxZ75vTHOelqljC1J4nPa9Q6pDxTRaWQKwwqT1yYYnP
	 y4R1+FZcjDJxINUN9yO1KiFDL2qyfqPe+uIIqAoXEjewRd51IG81gL7YW4qHFQVWbdx+R
	 M5tpEytvHRhy8DM51he94G2AlNneIhoz8zgtDInTIYk9DQKOqd3Vynv649NvBWUePzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYDR9qh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7S7fslP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BDA606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BDA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYDR9qh6;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7S7fslP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMRTf126510
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VS1qLdDlF87GCZCcrKTDg/
	Pt/iz+SnzF5pTCmmY/fPA=; b=NYDR9qh6Dui1yf0r9qV7/fHhIQtC8SWVvGmATq
	UwEZbAUuysqZ60yKAYV5lOGi2ofIE98K8SkK/xC91d92JCps1agI7apeL3LHhHhA
	TUKC8pWtEV7G1K/5MPbrYtJ/3oVRFiiWilevHcq9zqlNwQ2tIKRxqp3k2qw1WpfO
	z6r/zTHb+DkPn45d1bLzzhsQX4h+kIewe8Gv8t3cnoqMP8thNKx+eCy+QAxHiXEH
	DC2YAShVUdhktqE6vuFvE0uoE89wiITEbGHUviU/TU3ClwyTB7tD1Q7tTmyh/scQ
	Cmj8y6Coyois7YIZfuJYb21RhCROHV23SJiPR1//uo3RG77g==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7ny6b1mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:42 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4d1e90b9eso75864787b3.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956042; x=1796560842; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VS1qLdDlF87GCZCcrKTDg/Pt/iz+SnzF5pTCmmY/fPA=;
        b=C7S7fslPGpi5cp3Meb9/3f2xWwIZ9s1RxUE+Yqc/fselL7jfac+5hdwUs/kTO5DJ+w
         skAWin1voI+qzlz1rq/4OLdsE+bjjxui9tl/70JxdAyMe+5+iH10mUG3lWocoFZmAVmQ
         e8SI8D1LOAbGVrj+bSVAR0Auh8LimtNbZ3SPP3ePT7OQDLd6+8Spzfkg3GSIRDnm11MS
         eBrDwf1uiMDpufzh49YaADZaF4g9kfJ09i/kNoIiQkqym4oZb1jIJcqnUEc3J2gHRwfg
         LlvBjSpagxg90jWKnzyxdFyDc67vkQYFyNlJ6jcbDz98EZntRs1yNzMK9118rmOT9HkB
         f2kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956042; x=1796560842;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VS1qLdDlF87GCZCcrKTDg/Pt/iz+SnzF5pTCmmY/fPA=;
        b=AF6b+Htp9WzIlkUrgWyAUwkwvbsFMeqhx/BY0rRct+Z0Bp4HzJ/BGVBOAuU2/YbezU
         gstaM57gcVj2A4O7GTXkEgQnd1OJJS6eV9rSM3NldTisee41IhWkg/F8monn0GDwqCij
         SHjpdo/5t3Gh1N5pLa3KxbHmnvR4vdfrWZnmzb+O1YA/sSgVGBh9zPX4GOVc6Un/6WZQ
         MbN5ebNxpjbOHc9+KNYHOYDMhJlKctAi4CkeCHc1jJK2USb3qhcgqQpeH8/F3/eIEAzd
         6OgNlVfozuiYmsnS3nzCnEeUetRCvckiNrmg3JQdyLIaId5mZTIWiMD2q/5m5VvFoqZG
         +p4A==
X-Forwarded-Encrypted: i=1; AL+hErFXwD+kKz8ei4dSSFxT9ttHZjxNRNX8k224QRAwBqdOEc8hYI8oauXJiVYFfo1Yj7RqlxZmS3602fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oqPUYHLdCoXLd68orGIS+Ru+PoFi0r/nSEnE7r7Dt1tVaAwbn
	+ophedo3/F7wE5BXPGbqVhO6qGGdRkoR96Drq9H/ryfPlmJBnyQ7lXg+yPPDRtm0JFE/p8o6liE
	8NPP9+5BUaznPsmM3coM9sIGRxGI/ZWswkUsX81XYzbCP+LpuT4XN81NCwjcYCFk=
X-Gm-Gg: AZFdTZdOZCcorV+XhSxJeReTrzZa1Qh0pjRUlOCqjsELBrKjIT3TY5a+ZLZudqRGQC3
	Chq5PpCagInJfK2yUw5ZsxP6yaKjIeUFEGV90ddyT92GpQY27X13MQV3XtbQrN9+Nw9lFXCq9Yv
	DQBlXIxgN9WNlI3LKj25yA/tz2S3NF1L5WH0EkJKksxNDvXC9nb3HesUTbL4eMtg6XScpQ8q3wO
	hYnEmbuzywqS7qAZr23zrmNDr7wBN9YuSsY1rCDzJy0VmPrZgo5NVrUXfMn+qinsWogdiAcy3RI
	UMzkSVgXG2j3pU3Z9f6IcouIwyFBtE6I3zSRzXu7iW3ldhLCSvO9de4L2+pvpYHBcPyRFb3DwRs
	7uxxUE26s3/vnlvqTYQZEb7JAbR29NkkdiuMZoXR4Kg2WykzDlWeZBWMFw0jzlNcGorjct0zdzb
	kTJyNRlGBy0A==
X-Received: by 2002:a05:690c:370a:b0:8b3:5969:f27a with SMTP id 00721157ae682-8b52031c650mr109146637b3.6.1795956041201;
        Sun, 29 Nov 2026 04:40:41 -0800 (PST)
X-Received: by 2002:a05:690c:370a:b0:8b3:5969:f27a with SMTP id 00721157ae682-8b52031c650mr109146607b3.6.1795956040489;
        Sun, 29 Nov 2026 04:40:40 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520309d3esm116867747b3.30.2026.11.29.04.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:39 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
Date: Sun, 29 Nov 2026 07:40:17 -0500
Message-Id: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADEdDGsC/yXMQQrCMBBG4auUWTtgQqvoVcRFOvlTRyQtGVuE0
 rs36vJbvLeSoSiMrs1KBYuajrnCHRqSR8gDWGM1+aM/OecvXNRk4YgkY046sLwQ8jxx6yT1wDl
 0saNaTwVJP7/z7f63zf0T8v7uaNt2UpiV83sAAAA=
X-Change-ID: 20261129-riscv-defconfig-cleanup-41cfbee7a5d5
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3389;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=IxNdxORagCd9Y/c/XIcSWFJPuuEtGtCHE53/A9mdjR4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWctSy3fyTsq8vk/D5xtevlaWvKBX7cLK0PTCprAbe
 /WT+290lLIwiHExyIopshw+2pK99ZVPtO9zzh8wc1iZQIYwcHEKwETufmFkaNr88qaD5ebDy35v
 W7R4n7p7uf/8q7yO28KsP/rul5d8OIPhf9Cu1oOVsyz2qAS+vv6XtWBy4aXtB69l+ChVTXUXi1o
 3lxUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX6jQG15bBVIt4
 NZpKJREBE/xELScqK3akz6cjfyJKLvTsK3hd+HGgomDxZ5Jt0QZ1csFtU4WXD0nm3nkuPfQ4Z6Z
 fC8bYL7ZzlSTxQAvldDx7cWk1C22UKk=
X-Proofpoint-ORIG-GUID: QSKmbsfjp4N0goC6W7zti4QdNDjuF6xP
X-Authority-Analysis: v=2.4 cv=TMfQ2Fla c=1 sm=1 tr=0 ts=6b0c1d4a cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=N4DSjfo2bsS7PdwG104A:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX/jT7tWbDtkYO
 dDS5Ob1fb7A34oKv62Li2Dr6rwhP8xK1fN2Ef8JYb8Qe4vWgi8lB4NpFwRxj59etTWYT5Es4t72
 QsS5oLg48N4MToeYG6X8LjeOcORI8G8QK6g+bfmjpcH2TwRy/WlBUO3+xYZSSDEcYMRlupQcLxl
 WoFd/7lpMucBpuv6fli/69m+jTCVMfjY+brFSEvT6MXGGYBxIRtgO2nClEgz39zN0TQQzR9lD/e
 dhliiew+XwhLH0b0da7gN68sjhHNiviGIq45LrEGkS5Vg4/5IBq36ktn40zyT6tn9ijZKsDnoz3
 38MuO54V3DUDi5ZEdQRlzOxkR7MB7ljUsCQv1anr6SY01HqVmdxQC9MEdPVNKyfiilh4C6zwcI4
 V56Ys8OqkjlnIhGt3e7/KMLD668Ots5fNc7sP3zTLPv9LrPOIMmdAQx/xyv10G9U9KjHJRVgOX0
 ylxyfLQi0xvNyXE2+XQ==
X-Proofpoint-GUID: QSKmbsfjp4N0goC6W7zti4QdNDjuF6xP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050

While bringing the RISC-V defconfig back in line with what
'make savedefconfig' writes, I found several entries that need more
than a move. This series is for that work. It is grouped by them:

1) Patches 1 and 2: entries without effect, the legacy netfilter
   options and NFS_V4_1. Vincent Mailhol posted both removals in March
   as part of a treewide cleanup [1], and Paul Walmsley acked them for
   arch/riscv. Krzysztof Kozlowski asked for the series to be split per
   architecture [2]; it was not posted again, and Vincent has since
   said that anyone may pick up or rework its patches [3]. arm64 has
   dropped both since: the netfilter entries through Krzysztof's
   series [4], NFS_V4_1 through a patch in the soc tree, branch
   soc/defconfig [5]. These two patches are the RISC-V part, each the
   arch/riscv hunk Paul acked, with his Acked-by carried over. They
   also carry Vincent's Co-developed-by and Signed-off-by from the
   originals, under a new commit message. Vincent, please say so if
   you would rather not have your tags on them.

2) Patches 3 and 4: MMP_PDMA. It is enabled only through an imply in
   the Kconfig entry of the SpacemiT SPI driver, although I2S uses the
   DMA controller too. Patch 3 (drivers/dma) gives it a default of its
   own, and patch 4 drops the defconfig entry.

3) Patches 5 to 8: the rest of what a savedefconfig run changes, one
   kind of change per patch.

Patch 3 is for the dmaengine tree. The defconfig patches do not depend
on it for the result.

No patch changes the resulting .config. After patch 8 the file is what
savedefconfig writes, except for the THEAD_C900_ACLINT_SSWI entry, which
is not touched here.

Replacing that entry with the current name, ACLINT_SSWI, switches the
irqchip driver on, and on a SpacemiT K3 board I saw errors from that
driver at boot. Guo Ren posted a series for the same driver on
2026-11-29 [6]. I will touch the entry in a separate series after more
analysis.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-0-8eecb7fdd24d@kernel.org
[2] https://lore.kernel.org/r/febd0f7e-59f3-4ba4-8706-53c7353e3fe5@kernel.org
[3] https://lore.kernel.org/r/9d0bb966-91ab-49c2-ac45-204b1bf0e666@kernel.org
[4] https://lore.kernel.org/r/20260429-defconfig-v2-0-e4ed4186028b@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261111220718.2586239-1-takano32@gmail.com
[6] https://lore.kernel.org/r/20261129-sswi-v1-0-003d9b8b9588@kernel.org

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (8):
      riscv: defconfig: drop unused legacy netfilter options
      riscv: defconfig: drop the removed NFS_V4_1 option
      dmaengine: mmp_pdma: enable by default for ARCH_SPACEMIT
      riscv: defconfig: drop the MMP_PDMA entry
      riscv: defconfig: drop IP_NF_TARGET_REDIRECT
      riscv: defconfig: drop default or selected options
      riscv: defconfig: list two crypto options as modules
      riscv: defconfig: move entries to match savedefconfig

 arch/riscv/configs/defconfig | 21 ++++-----------------
 drivers/dma/Kconfig          |  1 +
 2 files changed, 5 insertions(+), 17 deletions(-)
---
base-commit: 2359fc3f3501b9de725c1f5699344c3ad11ac607
change-id: 20261129-riscv-defconfig-cleanup-41cfbee7a5d5

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

