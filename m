Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797619034;
	b=qEYJdJRoBm1ZHlJzkixXnOMbcVzrZpQtHXH+elDzR6PKOtQRkIZNYXIfcqPgJlsSYk28
	 Yxq4tRxtNnBL7DV3yRw1L0/3t1kMQ1B9Nvp6QVC4O8KHeaoZ4qM/3s7AAbWpyLG51M1y2
	 5OxbKHdUhEPma7ToqDx04Kjk7B9t3ReNCMjNBoioCheiJzMrM45g99nbpdq/+7V7IpQdB
	 sk2YaTPkqzdGmuMk1REY0AgXR8q+eO8NL4QiSi0uWmEEW+zbH98O/pnuf8YjpI6I+KLyy
	 MVy5wyqWl+BPVpY33ALK5NwChhJQT2A3WJl7cNb7RWsiIdms84RP4rjzJ2t3V+xkMTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
	b=BvPQocuau4fS5tFNBH6qt+GX9kT2tkoY6MdOC4zWOaTL9ssYTgKnAhYZ7e6HvrqJMIkd
	 ku4y3sJyOSCZYT3AP1fsT8TdWwppN4pGEZk6ODY+FmPbUuJhu0TWBTZIyyc76y+cpCqzk
	 rrmGDApUgaGFGzHxHhcFZMt4Vea40K4jTO0BJXnJ2FY0hD1GEuZGY6vN48G9oRoQAFGJQ
	 qs+jmQ7HPHeKiRxGL/ZT0SvRLK5FFaKdcF5uuxskgYs5SWLCP23FwpDlj4M5dMGwrvCE0
	 snKIDU+wQ1Spr/Avm74W0lFBl4cG2CCIWhAlIiRNbutommUMj9Qm89jtqDVcsetZZfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=Zbe3FfTG;
	arc=fail smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B70D606A32D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 18:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B70D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=Zbe3FfTG
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b931543721so1393537a91.3
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 10:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797619034; cv=none;
        d=google.com; s=arc-20260327;
        b=fqDUsKxkfDyjyL60MwT7JztZbPNyZNfATyrXEW0CKMVw91COYrPXjL+eYxyxNxOWuQ
         L5bhF9x4z26RpyHHgQWJiJ74MvcQVt9SHixVAv9IM3BJi1r0YGJT4d/ilM+f3+lemOKS
         XwmS8P4+MQHwFyXYh+2d1qL8pPnPuVHSSgDnNozCq7WYnn6aKzYMPZggYC+jHePN0cFS
         X86XYZRFxA/I+rvTuKzc0JA5ZzMJLI5daSQsXmwng7S3WxbYbSike5MMiGlP+ffjR0Xs
         ZlpBiJXICp+yCZZ0Pky5FvjZz6FBQ+KUqTCLaIHoId6iT/rNomNOevoAL7jc7dQhvOuy
         to9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        fh=LrM3G6RcmBZ425pLRY8E44TM1XcCb9gU9D3viVl1X8E=;
        b=fqMgBFfZKvtCJeFyn45rwz79hYMFOKpxT+98t8GMdR7rHg4R7cGQUvfXKYT1m4MFam
         O92NXO8V5tVVWBtQTwAW8pQdLv34QhQ1l6e6ASChDP7YcI7Gl2VmfIG+FRTUfz3bXdon
         X8g4JTm3mwK6l1nzRHRt/hzKHj/688BS4e5S+99BDxMCdRxom5/k1DTsUxA47U7LdMRu
         WWSGjN6ktyBKDIc4ByflWOr7ENuxRpW/yDrWOSN2uJfL6yqxlYUanNBCK8guF0CLGyLu
         uNj3JxRtLFgJ+k5iBuQkqtAQsNmrGDW1LGWcjMZmgRs+TCw/LmV6TA5jmzvmunGHk6QB
         3olw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797619034; x=1798223834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        b=Zbe3FfTGODCYYoHcBvKMAY+xnfPAUEdDbr/F+nmz4NK+lvVLBncp8A2akonbficNPo
         E8UZ2zqY+KkGnFUbwf2lPxyeBYfM3tOi07fJkp5+GIEEGWx/JYqtsuYlXtEhtEDlK6le
         zL3vySht3SZvPTrAnJv9gLi6XZXuCKBqVcL8M3X3IKMIUhwI9Epf4XdpnqRqdvTVPac4
         UNZDhj+9BJEbRsY+TqGIx3e29m4/IZY+GKHc51Sbspe/havSKZl9xovzt7G0OGwDPuyW
         74wrXnHdMW47XqWr3mL1XXKiTsnrb1/wO3WBqcnUFCbMqdqqMa8JitmE4hqq8iXfQNgr
         SeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619034; x=1798223834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        b=Qukg/S+Hqqp76EyudlvLDj7StzxKnO+Ze9RGUly0h72xbVPYwy4jJDAy/D9z+ukmz/
         zNp3c4NnmffEm3UYTE7rdSAK+7odOX8TCIXlxMLKWH1tOSsczMn4Ieu4OZFLF6/CiliI
         KBU7T7MEGvfAFziChoqrdAfBfy4puuntmECBdhXggU0i/ltdF7uF8rMrS6eZnYylpApT
         9Aey1STec2EiigHiu7BIKwyfXD/QWtL1hk/oxvYDATLWI4g2kb7yVoQat221eeVjtcSA
         qJJfw/9liW8c9eL9uKgN1z44nto1jPakW5LWwyoW1su9nno3q55VOZpelL2ir3fOXRIQ
         u5zQ==
X-Gm-Message-State: AB4q+uFtCBx5uUYbsIsW4Ab8oH2hZ/XghZUqO+v8OMACPC6wnVY21pcm
	23wsEqCGHSLkRup58FgdNED58qI8ZfZkk3otgGof39insRRsungIUl8s5GTVnURFkj/rTNDvWmV
	BG1OrybxVklkqdrb3jKhOB3fc6IR7CcRCNowGsyRA1Jxo0MDS7L7Q9Yq5OpD/M8BpMtOclG2scC
	AzWQbELjiBF+v0q1+vLc5dtWE5hYl1nQ==
X-Gm-Gg: AZFdTZeKX1erACvySI0j79m/YE37kJkX1hCO2V1Q848v3lTp1cXas9+6liD3AAcKCk+
	uea983AiKvZXQsvFE0hqeTf0PjZFiRGnmka8Ox5XLDlQf51g6VXyiz6vqmMgnQvomUF05oZWQC9
	H8FiooAvthwRmUCKHrgX0rC6jHuCXbGE/wBwaqgpLrrdD2CmIMekxkoreCqneLnlZZAXYa/CxwD
	t9BMLQ/KpeYGJdP0gtrMBlF98T4CgCTtkVDZj3//yuEuK6IMUCme+rC/GUobMesRqLOwq2qpBrW
	6hEiKKnMq7gtjikg8PBSdWwtOsTfwGoe3fUffhD44sExQVKV4xU2L0IlplRGq0PQy47FKlDarT0
	pCr4+wW0le1TnhH+0vQQtDKVdlkOAJG6ulgTaGNnblJR1T+YTFGXDy1s5vbU=
X-Received: by 2002:a17:90b:3944:b0:3b3:b8f1:f152 with SMTP id
 98e67ed59e1d1-3b98f5cd9bamr2580994a91.2.1797619033739; Fri, 18 Dec 2026
 10:37:13 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
 <20261218-dw-axi-fixes-v2-2-aab5b5ae0998@rivian.com> <sashiko-outbox-276605@kernel.org>
In-Reply-To: <sashiko-outbox-276605@kernel.org>
From: Roland Dreier <rolanddreier@rivian.com>
Date: Fri, 18 Dec 2026 10:37:02 -0800
X-Gm-Features: Aa3M54qhlJ1nWMuG2JMHZz4Zcw3OOchwbnmSLnK8qQtnuToFlCSffAJR-6LNdtk
Message-ID: <CAD1QhiR0Gb0dYwG8-eRYp=ybbJWfXi8vXi2epFLekzW5cPoDOw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] dmaengine: dw-axi-dmac: Report failed transfers in
 the descriptor result
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> - [Low] dmaengine: dw-axi-dmac: data race on vd->tx_result.result in
>   cyclic error

good catch, sending v3 of the series that only updates result for
non-cyclic transfers

--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
