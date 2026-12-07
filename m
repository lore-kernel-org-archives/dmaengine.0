Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647600;
	b=wEDVMFBETEd0uCihyC9+sceCfrtrD+xdF6Q0TLh71Mg54S1VZUcQEuM1cMRe2AqtezVp
	 1qRd4grSJmR3agt4wMD25TfMaUMWC5Mr7yYAR3GjQ/to5ccU8S1XMkXfcrv1APSIxhr/E
	 ocOk+jgWdiW4tP03uPG1Ao3UCBrq/pXWfpGOMM7FJmUrO6uv2BnAxAJeiiqjsOAv08GLA
	 cevXqDsfjgQxllOmWFuuK7vS210ww5kkfUr3q7BlHE5QX/J4ZX9335tStOWxrSPgQgnJ2
	 JUOOVPAQYRSLtn3QwlHsfp4uUc7J6XvXK8jgvDWi1F0Fb9ZLmjdH4AACtkQg9H1Nnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647600;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8ogAEbLC64l6qWditcPK+jWeERqm+ZnCNwpO/XqJ/GI=;
	b=1s5ys16g0Qc9WjvmbwwHQcfI3jdBcm909IIBlu/UPRPC/ebhI90vRifkthDahS4o97E0
	 Oeve1b6sfwndPEzU6Ke7SA2e1+2WnEcb8EOVuczw3TqJJZfR3i9Pne3W8VYP6wln5LpKo
	 FZ7l4/vPdDy6CSXPS12D7X9Hk+GCyJefqD5jANNaP/Mzm87o+f6Nc7dc0ndDsYEPEYuGS
	 UhyekFptBgbBDXge8SgLopxwcXPrlJ2XuGXnmPfRMvP8SucyzLBLhcyrvegl/g7l74xOv
	 9Pn97+OmAOzuNi/ItRQBzEExlytTECRgqYoFZhAwslD/tWZRop2SnVFoxu1U01TXKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ySJmfUJ+;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=UOYi9oAB;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD2B606A6BA;
	Mon,  7 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD2B606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ySJmfUJ+;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=UOYi9oAB
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796647594; bh=8ogAEbLC64l6qWditcPK+jW
	eERqm+ZnCNwpO/XqJ/GI=; b=ySJmfUJ+oW+ll8PjTdWs7rRBk+EPu/qJIp6v/Ttf0iqh9r2C26
	y29qxMrP8Bdits5/nI5YOyW9kAUUHZu6H5BA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796647594; bh=8ogAEbLC64l6qWditcPK+jW
	eERqm+ZnCNwpO/XqJ/GI=; b=UOYi9oABUR9clMGsX59jQfzpi4+dkE0xA0hLVaCJpDqK0S1tmy
	BCMerE1yWVcjpWQueykbM8ueNB0Y6EulriEUzI5ZaDLzp9UqDArr/vsjLDzQ74B449ZPNpAYXu0
	f/Ln2U1mfpLvZukK+AxS2JEitg1IUaw67kWzd3/ELBa8hyrX+a4Rff/O2+YEYu7TQnxRTlVZmqT
	5qSv7EVo0sMqDBaWEAQQVcdt3osriwPzpHgJu/obgzM/SnwcObliqEekm1e1uAkTJeyyeysv2A0
	R1leW9tNaGVn4Zeau0jT1ld6ubZT0hKqPqYGGl7vCYT7rxGd38gPE9rSWJvEqNo/n/Q==;
Message-Instance: m=1; h=sha256:8cVUbK+FBUu7NTCfsd5v0xvc9/GqYkK9lXuDM1bu
	J+o=:a/b4XzytV+/0KAvFNY5KF5lAc4q5unDR8w+PlOCf/d8=;
DKIM2-Signature: i=1; m=1; t=1796647594; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxp
	bmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwu
	b3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5r
	ZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:feQWZR2Ybs0eLY5OwULF
	Sp3naR8gbal64In/rChMoAUuuLX4g2InE46BkRSUPOnM5kjkZq/fduCYt/53Q8gwAw==|
	v2-mldsa44-20261206:mldsa44:VJeKmQnqo/JqczVskK50FQuy8m7/Rwl7W+hB89WVVo7V
	5UAwZMsrWUxzjL4gJXfrYjVngJ/yq+b7614rabApMetT+wJItCCLLwK9WO3jg5EGzZI9Fr1F
	XflYogRiQJyUbrKcn1k+pRbT3N/4Xb+uGNrC4jmnvGEChJNxfz6f2KvE3pJEnwcNsdZOEQjm
	kawE5lDKNSD4vRiOYbmNJFbekkXtrkK23u1KtFvPqdA9vcWwgpEv9PmB08uTSj0PdL9fixk8
	S+/mv3Ca/RdamKbF0IFSDCQciA+BhMCtBBlvx2/uZFCYuNZKgoERPW6UYrE+WtDxovplraLE
	+Ip0tZt+Kg4rxfl+P6J+nTVTjS2q9Ec8MghKdPHNvOmOW4wcDVUWMJYaVpPj2ZwzpBXyQsvV
	DadPKxfNHKubOLjkBg+b79EYaGKbLDdYfnSOVLa5vBlYUjFqlA7t6nzleBeHgo7n4T5cPimI
	u9yRBHShfy/vcsAxpBRwcSNzHLls8XhuyfZdQn2dDXUMcenIROBE//ZaaYi4PswdB15u/Rsm
	SfR5lMPAmBzyTVKr6EcVNBSDSt/jaJ4WcVcK6PLfQgD+RzwMXlGjJX/S+b3Qprg4uhqwrfgM
	pkQHPjUhUVCI7/f0MD8V2HD6m9RUlagyUJobG+V/x6mJyp0Zr6VUSnzklbA6Sc11Hta4tL26
	K+vq/NKvg8XaioUP04j8MDI+d8QGMXoBG61bRnoitvjuMImlJvUJsniAqfonXebpvV2b7iiM
	vYuqDSWa1hc4e0c5Isqe01txgaxi8ntKeQLsKjpmzQE4UQdUWnfIAeK8IZ5qCkfrTaiJC2xs
	CK0lt+xhvJSxrP/5pJa35fKhwijto09rVGpD46i2X7wQKfgqhUvG7RBHka1VhAGmk0YBsDtV
	3mgnF16s7HSnpauxJKQk0EKafwwHkt9uQWnv0NetlnRADJOPZCx3k99wMMz0uI3KJ+QkcSh0
	lboCuE/G2QeVEk8SfR4c69/BW6Urkj54YWjP46kaVsweW0j2V02bj+gaZ/bqyGfCyosjhqA1
	PDNozdinFaBXRl7cC2fcQa5rMmqLEXGgbXOu6VVguPD6BY20M2o7A1w5A9ZawCzLPLK+njuZ
	PUDwAC8xnS2cv4fpF2GQb+Q0+lvXRaT85bhtXwtN+o2gtoy9somV2P6Mc89OtJPhmthnx3+S
	kyn0n+N75zOsUKERWAoTw3IWi9Z4CmkpBwatCGf+hvZtFp5UdkMQ4GGk/n9d1RPa7KIfVXRq
	/i4cHzZiIM5tJy748O2zYDoVeDTd4Ngu3hLr44+E51h/U0kK9E3GmM1qy7pQ5/iIbpSXSQTu
	WSLaYSa44UrfS+OZUfwum+zrQggucfyUSBN9/Ahxtw89BqNG8rSD6vWJOmieOPhJXytT5UnU
	6eVqpxE9XMdMxu6ECmOPkznQ5E93PYtRBbKrLhN1TRpE8M60isJBJmnaBMR6yg0jmbOpKtpf
	Pgt5/G9mNEOX/JfLF/VHBTIQEE7+CtgUAiTUncWQyBwCEfFxb/STiEPf1WbHRdri7YsTrPzk
	An0RPG/yAAzwy9OaHPGSVgleFfqIwJ5EXkfoV/KW5lTGO9OhMTKhNTsIySLZCKBAEJCFEHeD
	boGiSiOuv5OILfOQEe6IEDR+2nELE1xCnowfseXmFdvfNtSQ0gxtwFyW+gn6dUwcweOJFOoK
	eHHnZrQfYvjkBHOngDFXBRgUqYiJwF3NLCyACyT+XWm4qGojUp+60vYSYj9QO++SKpvMXEMv
	/NDb7AR/9jVxRPEp/I2la2SuFfCZGT7BnTpAuWjVmRzB+QPiNz4gy1lZmdb2LdOQTH2oZ/y/
	rdd3oKpLy4+MEWHCsxMBjxzXHR9xDCg4Wzr7nRRVV5SakbBqd5buVN3uVJoeuJuicX7EGozw
	NXYj9jQv56CVUJ5gLmJwYWLWPR1dFFnAFds5ZV0YMDMgjG8utY0xcBEPxX+YA4Nd+pVY1iCv
	cqJBW7en8+V30rN2olENbwIyohTDtva5RdHdIoGJMgoAEGbSAwpNkSxpRUjMho1JTSacWp0y
	/udQyRhXTcVAWQ0kzypDsuBTD+QvM7kLGrgquRI+yaBMaUxqoizEljeJOVq/1/9pA8CisuZg
	5wXXYyIw/vlg7LbvSIYbGb62psCSr03TvZyYfiWbp0CdYgJDphGBn5CGY+sDVJ46cxhd9pyp
	+dbi8NHxk1JgV8PKnwVeKf4n3CPjwa41saB63HPv+8PWG9Xcf3tVE4Zyh6oVEECE8KKbrlLx
	0ok71OwkVlhM1A1iWbCBSoMRjrfugZE8CJ0Ayo0eQ1Ta+bBhFOyXWWypjMbeBiBYRJuFfWQd
	R4FbUb9PRbqoMulfHb9vFZVgdtNx0z5apNTzU73/ZqJX/oG+8OQ1Q2jcbpU1FGtcNDA5vPbX
	lSe8b03i7dYrHYZ0OBU2pIGE5mOfVHoQuXQwZ9JBAD0NyG70rHmlfp+KQsI6TQqKqu5Ovurg
	Br2sWETQsXXdZ772ANkp3nXJJP5+Lr9OKC9bnT5UZ75Ceqb3UydM8f3C/NhsmJM4vU1G7HNT
	qhhHD69Ry2WPhHmPFcJgD5eUEN1HkF4H+6H8UbEsOAcpsbdZVNFem9i4Kryh9fNEzmRqHpO+
	mOBG0YgAPDS4FOb87Wd2jq2JNNdU+5aGl5mMEF9rlWu7nDpGUdUNlO6ZAuIOr5MOigYBwNTo
	CiiDW/EpcrlrM4d+9D8fNowX14SJAJdoUOScrT+EJP7arWDEW3UN/Bo7wCL9ZquXvqG725SK
	UhpwnQ12wtFJlvdTq96x6wBKbXGF/XwWAkxxySg/sbvgN9NAibwzPErWFcTbEtnm8A/m3wrb
	EmHRmdZ/27GVMssIQwsODF4qRwAL8DR0OB8mWGq+ocMBj8Doo1cGA/JDaGiY7Hq6foJBMsx+
	I8vtfhhhulECcB4hxLoLXsIkszX74U/eCynl4w1cMcmbZbLvYwBPXgssZGCF1Aaw2/505fdS
	v5bKXM9jXFxGm01C3lDwxeqejhSXFNEpMM16PNAdFZsBH6Ka1iXJKMuLCCDW2DO06N/M+uGj
	q/Yiv7X3/loS/ZUsAc8AFuRARZeZleJ4xF3KJ4AFGXZjNGADBhARIicyTVRZeoePmbLh6/oC
	PUFZXXN3foWKl73eKCpudHt+gYmMkMnP0OTu8TtHSU1WWmxwd4GO9/gAAAAAAAAAAAAAAAAA
	AAAAAAAAABIfLzw=|v2-rsa-20261206:rsa-sha256:TZOIuiSOUKOOQ9reUCFX0TmhaMJh
	cs8+F0KV/Vo03lueU1TLJwMqSZR094SFlWexfSuKfLPbo6ln+ETZqRnNlMkS6ONI/oFa8Ox1
	1jWZzWNdYeONX140x+fEsmOKG58XzGxRWqXRGmDppcoDNBcKWXZiKMVAdD0I1n+ZyG5RJnEB
	bR3xAFX7cc+BkrOlGr/KQvPrYWDi1PeK3zxhsbpu2wFUZxTT+mhwqbhpsA9o0dR6dp+5LfGB
	1Ok6J0rxR2gi6cgXYlpMvmko9VhIPd2CH3t+N+JaUJN5Woqag0Q6jd26Fa28X79/DoVQoZuA
	ntBrot6YLqoOpJcjHxhnCxBARw==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH 00/16] net: ipa: ipa2 support
Date: Mon, 07 Dec 2026 15:46:30 +0300
Message-Id: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02PS4rDMBBEr2K0noZIHv18lZCFPq0ZDSiWJdkEQ
 u4+SmxIlgX16nXfScUSsZJpuJOCW6xxvvZAvwbifs31ByH6ngk7MUHZScLi5gQxGwZ1zXkuDbz
 UCkfUo1RIOpcLhnh7bZ4ve66r/UPXnkNHo+Cydlnba2/XNBwmupusSeDTeoMlmQxCSR1k+FY8h
 Gmj5PPKg6SUf5IGYkroo2kIXEo6jk5Kx3Da2JO2piL0doqt89qiZdQxaryR/VmhmWVe6OC48s5
 T7o0VqMnl8fgHkVXjEzkBAAA=
X-Change-ID: 20261207-qcom-ipa2-support-d798e3e9378e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=6248;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=a/b4XzytV+/0KAvFNY5KF5lAc4q5unDR8w+PlOCf/d8=;
 b=dxqQSdiZ5jd4ruGyGgxpDOYv/p18yOmjFKmxoUZy4qiEz1vRpd+PUR6cWfmwBHNvHGQF4LLK7
 Zk9A4xztMfWBNbpVSeWAuOzvvT8CI7lFbBS7kCsuv7cP8XIfLsT1USl
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

This series adds support for ipa2 to the existing ipa driver
It's a modernized version of this series: 
https://lore.kernel.org/netdev/09719f6e-a886-68b8-3fb9-cc0a92db41af@ieee.org/T/

Basic description:
IPA v2.x is the older version of the IPA hardware found on Qualcomm
SoCs. The biggest differences between v2.x and later versions are:
- 32 bit hardware (the IPA microcontroler is 32 bit)
- BAM (as opposed to GSI as a DMA transport)
- Changes to the QMI init sequence (described in the commit message)

The fact that IPA v2.x are 32 bit only affects us directly in the table
init code. However, its impact is felt in other parts of the code, as it
changes the size of fields of various structs (e.g. in the commands that
can be sent).

BAM support is already present in the mainline kernel, however it lacks
two things:
- Support for DMA metadata, to pass the size of the transaction from the
  hardware to the dma client
- Support for immediate commands, which are needed to pass commands from
  the driver to the microcontroller

Separate patch series have been created to deal with these (linked in 
deps).

This patch series adds support for BAM as a transport by refactoring the
current GSI code to create an abstract uniform API on top. This API
allows the rest of the driver to handle DMA without worrying about the
IPA version.

Testing:
This series was tested on the sdm660-xiaomi-clover-plus 
(not in mainline yet).
Pings are working, and web pages can be fetched using browser.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Nickolay Goppen (16):
      net: ipa: add IPA v2.x version definitions
      net: ipa: refactor GSI code
      net: ipa: add IPA v2.x register definitions
      dmaengine: qcom: bam_dma: add the IPA BAM configuration
      dt-bindings: dma: qcom,bam-dma: add IPA v2.x options
      net: ipa: add support for using BAM as a DMA transport
      net: ipa: add support for IPA v2.x commands and table init
      net: ipa: add support for IPA v2.x endpoints
      net: ipa: add support for IPA v2.x memory map
      net: ipa: add support for IPA v2.x in the driver's QMI interface
      net: ipa: add WAN filter rule handling
      net: ipa: add support for IPA v2 microcontroller
      net: ipa: add IPA v2.6L initialization sequence support
      net: ipa: add hw config describing IPA v2.x hardware
      dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA
      arm64: dts: qcom: sdm630: add IPA node

 .../devicetree/bindings/dma/qcom,bam-dma.yaml      |   22 +
 .../devicetree/bindings/net/qcom,ipa.yaml          |   41 +-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |   67 ++
 drivers/dma/qcom/bam_dma.c                         |  221 ++--
 drivers/net/ipa/Makefile                           |    8 +-
 drivers/net/ipa/bam.c                              |  580 ++++++++++
 drivers/net/ipa/data/ipa_data-v2.5.c               |  257 +++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              |  256 +++++
 drivers/net/ipa/gsi.c                              |  319 +++---
 drivers/net/ipa/gsi_reg.c                          |   12 +-
 drivers/net/ipa/gsi_reg.h                          |    8 +-
 drivers/net/ipa/ipa.h                              |   47 +-
 drivers/net/ipa/ipa_cmd.c                          |  253 +++--
 drivers/net/ipa/ipa_cmd.h                          |   31 +-
 drivers/net/ipa/ipa_data.h                         |    3 +
 drivers/net/ipa/{gsi.h => ipa_dma.h}               |  183 +++-
 .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |   61 +-
 drivers/net/ipa/ipa_endpoint.c                     |  268 +++--
 drivers/net/ipa/ipa_endpoint.h                     |    6 +-
 drivers/net/ipa/ipa_gsi.c                          |   18 +-
 drivers/net/ipa/ipa_gsi.h                          |   12 +-
 drivers/net/ipa/ipa_interrupt.c                    |   22 +-
 drivers/net/ipa/ipa_interrupt.h                    |   11 +
 drivers/net/ipa/ipa_main.c                         |  111 +-
 drivers/net/ipa/ipa_mem.c                          |  161 ++-
 drivers/net/ipa/ipa_mem.h                          |    9 +
 drivers/net/ipa/ipa_modem.c                        |    6 +
 drivers/net/ipa/ipa_power.c                        |    4 +-
 drivers/net/ipa/ipa_qmi.c                          |  426 +++++++-
 drivers/net/ipa/ipa_qmi.h                          |   20 +
 drivers/net/ipa/ipa_qmi_msg.c                      |  555 ++++++++++
 drivers/net/ipa/ipa_qmi_msg.h                      |  156 ++-
 drivers/net/ipa/ipa_reg.c                          |   33 +-
 drivers/net/ipa/ipa_reg.h                          |    4 +
 drivers/net/ipa/ipa_resource.c                     |    4 +
 drivers/net/ipa/ipa_smp2p.c                        |   11 +-
 drivers/net/ipa/ipa_sysfs.c                        |   28 +-
 drivers/net/ipa/ipa_table.c                        | 1116 +++++++++++++++++++-
 drivers/net/ipa/ipa_table.h                        |   21 +
 drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       |  185 ++--
 drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |   89 +-
 drivers/net/ipa/ipa_uc.c                           |  164 +--
 drivers/net/ipa/ipa_uc.h                           |   11 +
 drivers/net/ipa/ipa_version.h                      |   20 +
 drivers/net/ipa/reg/ipa_reg-v2.5.c                 |  240 +++++
 drivers/net/ipa/reg/ipa_reg-v2.6L.c                |  240 +++++
 include/linux/dma/qcom_bam_dma.h                   |    4 +
 47 files changed, 5519 insertions(+), 805 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-qcom-ipa2-support-d798e3e9378e
prerequisite-change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff:v1
prerequisite-patch-id: 71bdb8aa4d64bb86c63f2fe88794413dc18bd4fe
prerequisite-patch-id: 5c9324904715cf9f0229848b1eb04d78f1b9e8f0
prerequisite-patch-id: ee994a0a518d6ec629d3f643af49c15c946d142e
prerequisite-change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e:v2
prerequisite-patch-id: 72656713837004f8457fcf036fb81f4a446a447f
prerequisite-patch-id: 8e321a2a598c8dc92b28bce52b39b8cad42cd077

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

