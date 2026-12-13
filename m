Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194215;
	b=aZFNhyfop8hZ+Y7ZvEiemCyGdMVLXHkZ0XMTVlBEMF3vtExn9uFGqXn7SfcVkVKeZhf4
	 igg5PLbR5x/Lr54S1j2BZM5t8jMXpTJqsYJgnWose7vGJp/nE3zSplApTXAsKlctmMZFv
	 tIEPaMbmzwodbLb/7XOpX3+SkhFbPLaT+1LJUp7eV51ZfDUSlBJHPJdBN8nH1JhcO9Rii
	 nBypev/uh5yyvv3IGR0ComQ2O1Cj2ad3JF9pZRTw7nUXn6pt9nRHagym8Jihs0C/m3uMW
	 rlh6bBEG9ctKoHkFpZIcurWthY5kB2DEwqEd4o5Y1pk4ycNg59AxBd7k68cXE+6o5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194215;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=F6xKsNoSRp7iUYYoUVNZM6S/0XFFaAZEJjyJMNdQBbM=;
	b=A62YgowAf9dgWn8PUW8htUzCSDj2eSzb0Mb86sSRXbt3/JxVBmgid6O9qtcxgF1P0CHh
	 aM//Xup3pH7noFt3W58aZxmMAZ37nPhSRz6VQqtSpx4FJBb5dI7gwCfcXwMjxTW5KaBA4
	 uGy8uFYMqz4pvYcmKdlRn4sTSgNWEVVITP/IblUBIillQJbxRZ1aDusLyK512lXyWCCsS
	 +ra1Vwcv7rpNchXPFWBhJ57uQQH2J09EUh9My/kqVVv7PmXFBRIuKnJBpQzBEFT5nw15t
	 5U0MeKs7yskQjVW1SERyqFEQcXEsvkfMLkllTqiVyT2pxl4PE239UNF7KKOOzX1Z5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=muOnP0h0;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60C4606A31D;
	Sun, 13 Dec 2026 20:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=muOnP0h0
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnZq65FMWz8scv;
	Sun, 13 Dec 2026 21:36:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797194210;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=F6xKsNoSRp7iUYYoUVNZM6S/0XFFaAZEJjyJMNdQBbM=;
	b=muOnP0h0e098YXTALJ9jaE0NlPBnfkwKlGyVszvZWYG2PiTRvkRj05YxNQyXJuwUuhygXX
	mZG1xV+0ktAQz8Q3AAYS7JhmcqgOFqfWJWaUxOeYqijCzf7a1YSojZULyiFUclOjAQNF/v
	hhGCKmMeJSeooRDhDbou1Jp6O5N6qq/oythuq7HkoCA3WBk6HB5LjAspBmX8T3KmPXVOYh
	J/Zi4l8l3aj96y0xrHCAKP4HuV8e8hCva4MdktNJJGBYZz7kxtS/BFgPlzz19FMoat0D2v
	YVSxbnPdY6gfQem+dB8C7iqbcrATaLFmVNdg3fyabV0ONVzWCKPg0UFO0vBn3A==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Documentation: dmaengine: remove needless dots
Date: Sun, 13 Dec 2026 21:35:38 +0100
Message-ID: <20261213203538.2756857-2-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 5jzu93rk3h64rxkjyeqqhipgaxk9zbt6
X-MBO-RS-ID: eeec041f84e11c0abdc

Remove '...' three times.

Fixes: 179a214e9e98 ("dmaengine: doc: ReSTize dmatest doc")
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 Documentation/driver-api/dmaengine/dmatest.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/driver-api/dmaengine/dmatest.rst b/Documentation/driver-api/dmaengine/dmatest.rst
index e2a63cefd7..847ae1ace5 100644
--- a/Documentation/driver-api/dmaengine/dmatest.rst
+++ b/Documentation/driver-api/dmaengine/dmatest.rst
@@ -42,7 +42,7 @@ Example of usage::
 
     % modprobe dmatest timeout=2000 iterations=1 channel=dma0chan0 run=1
 
-...or::
+or::
 
     % modprobe dmatest
     % echo 2000 > /sys/module/dmatest/parameters/timeout
@@ -50,7 +50,7 @@ Example of usage::
     % echo dma0chan0 > /sys/module/dmatest/parameters/channel
     % echo 1 > /sys/module/dmatest/parameters/run
 
-...or on the kernel command line::
+or on the kernel command line::
 
     dmatest.timeout=2000 dmatest.iterations=1 dmatest.channel=dma0chan0 dmatest.run=1
 
@@ -102,7 +102,7 @@ Example::
     % modprobe dmatest run=1 iterations=42 wait=1
     % modprobe -r dmatest
 
-...or::
+or::
 
     % modprobe dmatest run=1 iterations=42
     % cat /sys/module/dmatest/parameters/wait
-- 
2.56.0

