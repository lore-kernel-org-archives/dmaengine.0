Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647619;
	b=1j4iqE4k2/YHQdLTANfobE4WIF9pBW8oluC41HG29zjRbgIL0XL34iPvI9xVHD/aMljS
	 ocMx2oxUGj5o+fd5jurlK3iC7GxlfzXsEvbQzixlxt7nYZeoCoW/GL6UHQybbwEhlyhVR
	 DIWaKfyZhgXnYFBL/sl1AEhjhzdkh0ZYUZ5wTOKxwHS+MsmMLOTlPyTR+5nJetVE3/M6w
	 Q+nKV2dGKaXQFVbJ0eVuLSXO2o1z6oqVQVdRA8ZQwsf4REe8TTc52zbnAh1pakwYy9glD
	 4CS9X9rltQE2moUDm4YqwF4rs2OpGGZKcaDi4iC2rEl4r/ocy3bOjxvsdc2Izataf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647619;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4hCAQ3CpuhwyMknoDIxRlcyVVpG8iX7dDj0LFS8cE18=;
	b=v3LQaorAvV9GnjAW/17FynFf5TqYet/Rku1seWe1lzdiMvrve/uMFwUaVMHwQzzuDMvn
	 9MBfrsLp4DBQsgqby9CBTwkIQSsP6rojXoU50/J/SCycEdxZYhmwUvxBMghw6fbbix5un
	 YC1VblW4khX1f9hJqkWZ7yBSxA8eAL1TqX5d6sUdBzwelBqespgg88nuaD51LnXLxlIhr
	 zk5B91Im62GQjyaMXOzX8lqMDLJ9dYViSenYQtxR0htaojva7I80k7aVcuUQ8zTKaUnXN
	 I6F2tw4qR9uLCX0LFCsmb343/0CNsAQdajlygMEq1KUakHdMzG4ui3JElIKIKnREeSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=omxwOHS6;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=NHfZpDGG;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C32160A2635;
	Mon,  7 Dec 2026 12:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C32160A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=omxwOHS6;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=NHfZpDGG
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647606; bh=4hCAQ3CpuhwyMknoDIxRlcy
	VVpG8iX7dDj0LFS8cE18=; b=omxwOHS6XDc7mBj2Sg23wReOoHGYG4RHqPRpiaYJ4At8KuASTI
	mn94mUTUW1IGcDyBvSw9QiakN53mltAOCnCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647606; bh=4hCAQ3CpuhwyMknoDIxRlcy
	VVpG8iX7dDj0LFS8cE18=; b=NHfZpDGGBYDCiD5JRSjv+LtO0jIvo1OryjXUU07MXSirmEnbuj
	dSUQcfSuUYLf2HglIH1Dp/L1LZcgvbYOvV7jrIf7X4LbyqC7kTsy8PTDXd9u7ANSJ+qpkTBmum/
	mX6dcrq9UWPKX75kwCdBMPJoz/YIjuPm1b6paHGxhFQBtt3Fks925XlcIbMJ1jHVPXAY5NnGw5W
	3AgE7c+9BlY8/iBwV44AIW1rdo6NlpoCke/WPSHQVLlrUlKdEAnqfUhWV60b1nflBA5x2xvV5uu
	LCkWrRjkr8d6UqwhjcAhcvYYTlDWr9MR+DHA2D0EpNhbt1WptPmgR7pyBEcap9dTLzA==;
Message-Instance: m=1; h=sha256:H0cCySGGL+3b1PAnWtVDiO1AMUjgP1O5/Sm9dRK5
	pjU=:du0AuJqdhqLuChYurAsOdwvbQZL0Vm/hsXmRwL3fHhE=;
DKIM2-Signature: i=1; m=1; t=1796647606; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQu
	Y29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5l
	bEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:1awcBX4j/UArZjeFyZobXz+Yerb8h+87hSp8ICqU
	tGsVJDr8m1P+XujNbdPSuK31r3yiYGoCFmeWqPop2eoyBA==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:tjUuUh2rWRF7vnvqV+S/1UxV5HwLK65PJ8YCtUHOffnXKVdN
	P6pzUF3NK62dePGy3HEVkPzfp05Dxcg6Rt/TiO2636UnxtfzbRqvrw1+EkRVElyLY+PkECvO
	SEJ12yMFBDUZ0jPFT2A0YVPc3WT0Cu9RK+j5O33iVSwMI0SkUW9eqfQRGVRhv8OJnqC6m1VJ
	C4BTsJ7GuMZ358QfzxrVjG6ayK0K6gAEvPNjNkCs4T9MdhOtSBHGsM5OCkdidx+ve7JScoSX
	M/cataUnb2wOo9QMV6xLfJqjXqGmx+/zKowMn7JSiW5Uy7zXHhFpPlFbnLWJbNtL7OA5n6oq
	apkEkg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:40 +0300
Subject: [PATCH 10/16] net: ipa: add support for IPA v2.x in the driver's
 QMI interface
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
Message-Id: <20261207-qcom-ipa2-support-v1-10-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=2511;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=du0AuJqdhqLuChYurAsOdwvbQZL0Vm/hsXmRwL3fHhE=;
 b=khjWuFiJJBVNwcMRu4F6S6cTMNYEUHrx0zz0ZC65guZvvkHm9K3KvT3ceCYTgVwkK2lxC1Jjk
 mj4GgdPXPKNDMIcTWrQKQnwonknHDwEfHin+r268SCJlA2u73v7QjWX
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_qmi.c | 23 ++++++++++++++++++++++-
 drivers/net/ipa/ipa_qmi.h | 11 +++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d771f3a71f94..57f15a25e4ae 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -342,7 +342,12 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
 			req.hdr_proc_ctx_tbl_info.start + mem->size - 1;
 	}
 
-	/* Nothing to report for the compression table (zip_tbl_info) */
+	mem = ipa_mem_find(ipa, IPA_MEM_ZIP);
+	if (mem && mem->size) {
+		req.zip_tbl_info_valid = 1;
+		req.zip_tbl_info.start = ipa->mem_offset + mem->offset;
+		req.zip_tbl_info.end = ipa->mem_offset + mem->size - 1;
+	}
 
 	mem = ipa_mem_find(ipa, IPA_MEM_V4_ROUTE_HASHED);
 	if (mem->size) {
@@ -520,6 +525,22 @@ int ipa_qmi_setup(struct ipa *ipa)
 	return ret;
 }
 
+/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
+ * request to the AP.  We start operation as soon as the
+ * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
+{
+	struct ipa_qmi *ipa_qmi = &ipa->qmi;
+
+	/* This is needed only on IPA v2.x */
+	if (ipa->version > IPA_VERSION_2_6L)
+		return;
+
+	ipa_qmi->uc_ready = true;
+	ipa_qmi_ready(ipa_qmi);
+}
+
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index fb15ea7f47e0..12c73a0a707e 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -57,6 +57,17 @@ struct ipa_qmi {
  */
 int ipa_qmi_setup(struct ipa *ipa);
 
+/**
+ * ipa_qmi_signal_uc_loaded() - Signal that the UC has been loaded
+ * @ipa:		IPA pointer
+ *
+ * This is called when the microcontroller indicates that it is ready.
+ * On IPA v2.x the modem does not send a DRIVER_INIT_COMPLETED request,
+ * so the microcontroller's INIT_COMPLETED response is used to determine
+ * when the IPA is ready.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa);
+
 /**
  * ipa_qmi_teardown() - Tear down IPA QMI handles
  * @ipa:		IPA pointer

-- 
2.56.1

