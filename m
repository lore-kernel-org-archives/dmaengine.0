Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008029;
	b=Wvs3Btm9r4v5mkcVTjytw7RiA7ex+3wUtbVIkKNJuzhTZ1HehmCAe3hin8xPPp3kyEvq
	 wF+4HKitajAb5YT/uN/ajDtaYXdPBumorN59DUdPjdcUepoXJNkjxslb2AvJxU7nXg2bi
	 EikQe1uhZZ76IrzEpiDTEZZcFh6gsXz4qvhDTnFFLSZX7t0uz87xyRI4pqOIHbI8M8FtP
	 IykQMOAtmBw5/TNirjBjUGDjHzM/9Ku2dkRS2+nvw3jctX29fqD3ma5pZoyWUGYB351sD
	 u6FO7PkEYGOr+kIelaeEaJiispslR+TsGBQzrufMcjwhsCgnSCV6YSlmsIkU/tXucAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
	b=wx2UObIkrzp/uhVBD21NXHwOY1wj1kJRZiXG08fL3phpadYUHWCqfIJaBFP51KbH5Pdc
	 otF5J5wKY3VcNkNweUsmFvuI5S+ygKpSQNNVJSxKAkCIdI0CdKrCiUXWfdGsyryu7uuXl
	 kULSYCLAoUk7N+9tiAsjtEZlkToNxKDbyd6zGjbTMuiUA55CAvEIZFY+BRtgNcAenTmc6
	 r2Y1hROhVyIuyKHunOrHqclwyMO9A8htQsBIlY3M6bpJLejOMJzbkk643enpLkU2/5k/p
	 fGx++d7MRe6gFs0C4103mLYBYF7++RLwyd+iHyYxZ1OHn+pVrh5ocEfWYkY1iCPJtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlLE6ESv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYH1KnLu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0218B606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 16:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0218B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlLE6ESv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYH1KnLu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvOXW511197
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 16:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fKxVM11dWVoTH+0h1fFxyE
	cT4Eu1rhT8p0DBKk49fM8=; b=UlLE6ESvXjt3iYy2yVfUP8QPfsYbuCfCVsH2zI
	IyLHWWFnycmmsWe1gLK/JEmsxzQjGCcQGNDs12IcKdZA2rS6NWgJaAbK/g1sEC1W
	uxab9fiMFCdnRbuCJHqtCxcUHnfHUDbHtlE+Wu/32yLy78c8WU4ZIMI2Vtf7HV4A
	oSVHqVz1d7DG9qaq3ABfuYDY+JTjvf5XyKuNu2bXM05kOzWE28n+odjJnD/96Hn5
	ka1VFTcyzFdALju5tvYb7j+9NMhDyunr1jP7In1vnweNHbd8o6pR1AAnE+2iPfBB
	gFykOQNQASwz3ry5XhqS1h6U+DcZBmWqaomJdizGcQhqw8QQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2dpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 16:53:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso1024732b3a.3
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 08:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008028; x=1797612828; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
        b=fYH1KnLuLWsERmrQDBflqcGlQ059eZq/GRb83fIuyzhEgjUiIyA1oEbHmIswFfOLpL
         KF96Oy53IcmCpsjKLMYrCGXcA3aLXd9GUZ9Ef5JP1MSahQz/Q/jmzMXZOsqHXPq1bUHW
         1bV7v3hZj3gC4eCqcUssemF+R34WZtLCeEhj8fsFiL2p1JuaSCFk2bI+9uFXuY4mIpsr
         WB9y1D2c6oxr2+nx/o5hUKqe4XOQqkP1M3G42Mfdli9gQvAmynqzwniAt1CTcI7mc/YV
         B2LPdMQ+5+BA3KiF3uAixKfbgRpxtLVW++mjIJTvJbHLfImaReUeapVk2ZOqT3hMJWvx
         OxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008028; x=1797612828;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
        b=vUL+cpJnT3U7Xk+N1Zvn8uZcFD80I/Zaf6SVP8ErFOm0Ca/XK4M4TimpRyDPPRYpfh
         jxGmH6sazp6Kbh7d5CMff1m24YN45oMoShZKYDMEESpaMLm22JwspfbP3m70UFT5yWuB
         h2CkUuBoWqPE/WM8k2hQWlFqRygZqQZmJgeqrrfOlrDBkUHMAkG8l+cH2M7j5xjwWiJl
         ymc2DP8O4M9SjPYjLNi6rBAlThATVjxmg1GFvY/5Xr3IyaexISPjmZ4ydyVKm0mmJyJK
         rM5Z0fiWEVgRZUcLpILPWPs8T+Q2Ev6YwBjRemG+U4fJ3HEUT3DxNspkH03WwBQUuWLW
         QR5g==
X-Forwarded-Encrypted: i=1; AL+hErEytAinjV6MP1oIAlZaXF94lGCBdbp3+mC1vOVAnHHaJ2XKgaAPlBMTtYiCvjpg/84I1pG9lLTXoVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPZrrcE66RrgQdYU5JHJeEAz7FOjQrc+gd1KlVEU4xeMVSuTsZ
	8Qe7flJozjoc3052+NAakd5Pzlg13zKtNmOh0H4TxkHAnCstfWH4/bGAUjRYmbPu+FE3LVMlPsX
	CSIBcqYb9ziauX4OJZuQmCwEyRD3uoDkH9+CssEe4WgZL+ZVKLIBgmjPJ7j09M0Y=
X-Gm-Gg: AZFdTZca8XlCPoYGAyGKgIercnRUV2aSOYXMVnqVK4uGDHQnEzfLUBu3yQSyjut5bgH
	BiiP0JYojYb8dQRwhPas5eBOrcVen1JLvBxCUSQI2vPNG4p7lhjXnBgE8m1CE4aEzvL+vlIszdl
	xOUXS5cceaRWwKRoVstj3hzZ+GtJlp5SbPbRYtC6dzCLpzfa42naK8TwRNOL7TY/QsUvnY8cQ75
	82eQT4/DcGz4JXw2FPaVViSyAHqBofsgoYNmkxeHhKyci2deBmoxmRiXlFMYz565rWT1ZYhCGmk
	lEDwvTCKXQAa3jV+y9jcYif7eFb1sbETZwnpPN20mefK7SnyzbjCL0ZcjjWT5QFAuJwcnubmorT
	h6q3sNsdnhBEogId+Nc+Wp5TxR8JA7bDFGcr5rvCVE0K7cKbYWLZCWqtMQAVc7n3jkgGSy1hks6
	TRH7n63K8=
X-Received: by 2002:a17:90b:2d50:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8ba6b8177mr2493938a91.27.1797008026084;
        Fri, 11 Dec 2026 08:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8ba6b8177mr2493914a91.27.1797008025385;
        Fri, 11 Dec 2026 08:53:45 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4648412a91.9.2026.12.11.08.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:45 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v5 0/2] dmaengine: qcom: gpi: Add trace event support
Date: Fri, 11 Dec 2026 22:23:18 +0530
Message-Id: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH4qHGsC/4XOQW7DIBAF0KtErEvEDNhAV71H1YUx44SqCS7YV
 qvIdy92pSaLONVII31peJ8Ly5QCZfa8u7BEU8ghnkuonnasPTbnA/HgS2YosBZGAm+850NqWuJ
 57PuYBn7oQ+TWkquUV6jRsvK4T9SFrxV+ffvNeXTv1A6LtlwcQx5i+l6bJ1ju/i2ZgAuunei8K
 OOdfIk57z/H5qONp9O+LLZ0TXjVrLCbGhZNQGdAS+ucMRuavNGw3tRk0Uyl0XVaVbXDDU39aQA
 P/qZWjbwwIJUFfUeb5/kHctUQxr8BAAA=
X-Change-ID: 20260831-add-trace-support-gpio-99eb54d42729
To: konrad.dybcio@oss.qualcomm.com, Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008021; l=2561;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=AqpdSRWmytsQkywwPl/5ZoI7zc4g57xTaLmVmY7q0Yo=;
 b=ZOfRWn91vT1pTKUMdsouB9TLMkRZYIrAg9DPIyVL1/rDLcpyQcD5RuuSF3xM6t0Kdvda3anYZ
 BcvaFXlThhtA+EPBiRTaTeBECf3saWIRi7zpbc5hNW7Un//r9b/pFAz
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: U6_yYDtCDwAkxKZN5Ror2Qc1mtbDPERv
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c2a9c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=bdZYBwkQuwfaf9MGlS0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX7ApHgkHdHH5A
 +tkhQSSqCKf/4VLYc76/UQpj/OmdKgZEdaN1jx9bS+bzUtthzngM5MwAn9meGlwCWD3xD8ALo07
 aeM8oTYZI7wPkKsZUeJMiyux7LbmsVqnoyUixLPNleNgY0uSa6BLAKBi4FGaHgJwdtjS/lyplGM
 9ZBplzeVI1Gei6iOzs4mjnefOClruMlWRPOFziDU3PPJcKXWYLrbQW1HquaLnu1evUNMw1WumMV
 kvct4fLFPQGigEbqXYDb9O3F20gioBL87FWnP30h7iC+N6+l3NaFmcI2gZzoyQ62SGso6ddTs5b
 OBpo+mNN5E6fYgGLDH0AnqKQAcZ38JNqSwHp0cI0epWVc+mxml7qHkJFuOOZxMhCgcg344X8EYI
 98+BXiUmGTwpW8jF78XLVbJls+0YTXoHp7WOVhH5d3PD/oMBKGFcsdWVlfhCAa7Bbh55TZrShYU
 DReIziwXldWSF6BjCYw==
X-Proofpoint-ORIG-GUID: U6_yYDtCDwAkxKZN5Ror2Qc1mtbDPERv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX45GXSx1Zt9gd
 5yNGdL8Vj0bq3pzPArAzfl3z2KB7LYnsOwOCbYrxL1+91T8ra91SuswsfoPioibXPSz4yRKLrNI
 ydTTDBPc6c7VkUfE/KrH0s4JjgWbq0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110067

This series adds tracepoint support to the Qualcomm GPI DMA engine
driver, giving structured runtime visibility into GPI DMA behavior
without requiring invasive debug patches.

Patch 1 adds the qcom_gpi trace events header (private to the driver,
in drivers/dma/qcom/gpi_trace.h) and wires the tracepoints into the
driver alongside the existing dev_dbg() calls.

Patch 2 converts the remaining dev_dbg() call sites in the driver to
use the new tracepoints instead.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v5:
- Remove the now-empty default: label from the event type switch in
  gpi_process_events(); a bare label before the closing brace is a
  build error with GCC versions prior to GCC 11. (Frank Li)
- Link to v4: https://patch.msgid.link/20261109-add-trace-support-gpio-v4-0-85ed08134917@oss.qualcomm.com

Changes in v4:
- Use TO_GPI_EV_STATE_STR() in the gpi_ev_ctrl_irq tracepoint so the
  event channel state is traced by name along with its numeric value.
- Link to v3: https://patch.msgid.link/20260926-add-trace-support-gpio-v3-0-8572bf7456b2@oss.qualcomm.com

Changes in v3:
- Move the qcom_gpi trace events header from
  include/trace/events/qcom_gpi.h into drivers/dma/qcom/gpi_trace.h,
  since it has no users outside the GPI DMA driver, and squash it
  into the tracepoint-wiring patch.
- Drop the redundant per-function breakdown paragraph from the
  dev_dbg()-to-tracepoint conversion patch; the first paragraph
  already describes the change.
- Link to v2: https://patch.msgid.link/20260909-add-trace-support-gpio-v2-0-01f81739bb88@oss.qualcomm.com

Changes in v2:
- Reorder TP_STRUCT__entry() fields in gpi_ev_process, gpi_alloc_ring,
  and gpi_ring_info to avoid holes: 8/16-bit fields moved to the end,
  and 64-bit/size_t fields moved before the __string() field (treating
  __string() as 4 bytes of metadata). (Steven Rostedt)
- Link to v1: https://patch.msgid.link/20260831-add-trace-support-gpio-v1-0-7b0fd0d0ddb3@oss.qualcomm.com

---
Praveen Talari (2):
      dmaengine: qcom: gpi: Add trace event support
      dmaengine: qcom: gpi: Convert dev_dbg() calls to tracepoints

 drivers/dma/qcom/gpi.c       |  71 ++++------
 drivers/dma/qcom/gpi_trace.h | 320 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 348 insertions(+), 43 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20260831-add-trace-support-gpio-99eb54d42729

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

