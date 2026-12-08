Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.201.215.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721234;
	b=4SZP+RT1UEXIoxnrLrueFXb/6TNA+aOiXgI4M6p5ansxjaf1cWAY7bkhoqPIanKqZr47
	 ItLHoR/okmwqj+ux4UySS7IPx4nftFREJCS6yae7kAAz+6uCajoha/Q0YNijy5Y5PdCie
	 I5AJ35rC++B+r/L0ZQd6jiKtLJMF8KuMJA313gkqxsdQReg4RDo5nkDZ1Uvs5LrqRFjAC
	 TR53RibHEtPzMc4R8F6ZrMOnJW1fiZJ3crxBBwF9zTSGNH3+yjjRcuF0PapDb7sfaJVgO
	 w4x+xnVO8YLZEO6An1cEww3bQJOkg0u0zuNBiZQIkBREhzDvJaWf42Na8qip9V3ejWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721234;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:
	 Subject:Cc:X-Mailer:References:In-Reply-To:X-Virus-Scanned;
	bh=NO2g/0fp/vVCTS0287kMZ4O1kIypQQ91XONt7ukJSEo=;
	b=KAwgJIxSUb5SromcEEtpP1TqTAoFYMALk2jQ0WwELadfgDyYIaJsp4oj5FU8Dj06Ojty
	 s/oBZne496OL83PV0H/l8VftoWd4HFRbDko1n8al1oncRTo8OO1O2JSSsHk/cVr9TvmbT
	 6tKX74xdtaI6WlRxWYV8i91HrNpQ2lVSrjvCn+dfOOZFBQXeCq+YFF0Nc86KFws4LaUNY
	 1XChdl71kuIUZ3MgpanILhhNImkKhBaZoKEbGrMoJ+GRGSUcDF+fYMoOrteYITGSaw7kW
	 vGrTO1NztGrX6O09WWGm0C6HaAQuTp7TlpdHfW28SC51/GuTepvIPBMhzpweXORzlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=folker-schwesinger.de;
	spf=pass smtp.mailfrom=folker-schwesinger.de;
	dkim=pass header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=ppIS69VB;
	arc=none smtp.remote-ip=195.201.215.122
Received: from www522.your-server.de (www522.your-server.de [195.201.215.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C471606A33E;
	Tue,  8 Dec 2026 09:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C471606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=folker-schwesinger.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=folker-schwesinger.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=ppIS69VB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=folker-schwesinger.de; s=default2212; h=In-Reply-To:References:Cc:Subject:
	To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=NO2g/0fp/vVCTS0287kMZ4O1kIypQQ91XONt7ukJSEo=; b=ppIS69VBAlSOcEqsfYbWVF6cDk
	yxTXD/N0gJOgdjwVcXKpQ8mQu2QUZFs60t2YbHCDkHG15uKitjoWWJpshKEc5/gQihB9o3x8s2PVM
	GM291+vEy7loMAfIpaulZaPqv1WSYlPhIzpOOJJwTne03xMiwsFtm6+fHUUa2h6G6B4gClSFM2thr
	aPnnieJoU7gJbJGbXulEFBzXPcaucgiJD7EyVcRr6n2EQ8uA65RtBtixhlxVfWudcsvLBZQ1wPqyV
	/frOe0v+iv5FOJaM7EpFmwX/4I3Fu8e/D4a7iJ1Wt0GFqIl4fRqZ80XSS15HyIFmOaxenMEL09j8E
	xc/jaWsg==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
	by www522.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGi-000Pa4-2f;
	Tue, 08 Dec 2026 10:13:52 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy08.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGi-0006mE-0g;
	Tue, 08 Dec 2026 10:13:52 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:13:51 +0000
Message-Id: <DNF8IR4U297S.BNIULN1D32L8@folker-schwesinger.de>
From: "Folker Schwesinger" <dev@folker-schwesinger.de>
To: <kernel@nullptr.com>, "Vinod Koul" <vkoul@kernel.org>,
 <dmaengine@vger.kernel.org>
Subject: Re: [PATCH v2 3/3] dmaengine: xilinx_dma: Allocate AXI DMA segments
 in ring order
Cc: "Frank Li" <Frank.Li@kernel.org>, "Michal Simek" <michal.simek@amd.com>,
 "Suraj Gupta" <suraj.gupta2@amd.com>, "Radhey Shyam Pandey"
 <radhey.shyam.pandey@amd.com>, "Alex Bereza" <alex@bereza.email>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-47-g11dda97675fe
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
 <20261115-xilinx-dma-work-v2-3-681ed00c15a1@nullptr.com>
In-Reply-To: <20261115-xilinx-dma-work-v2-3-681ed00c15a1@nullptr.com>
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

On Mon Nov 16, 2026 at 4:43 AM CET, Jeff C. Jensen via B4 Relay wrote:
>  [...]

Tested on a Zynq-7010 (with 32-bit S2MM) and a Zynq-7020 (with 128-bit
S2MM) with an IIO DMABUF client on the dma_vec path. For some more
details see my reply to the cover letter.

Tested-by: Folker Schwesinger <dev@folker-schwesinger.de>
