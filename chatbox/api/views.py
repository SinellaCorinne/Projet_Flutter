from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
import requests
from django.conf import settings

MISTRAL_API_URL = "https://api.mistral.ai/v1/chat/completions"

class MistralChatView(APIView):
    def post(self, request):
        user_message = request.data.get("message", "")

        headers = {
            "Authorization": f"Bearer {settings.MISTRAL_API_KEY}",
            "Content-Type": "application/json"
        }
        payload = {
            "model": "open-mixtral-8x22b",
            "messages": [{"role": "user", "content": user_message}]
        }

        try:
            response = requests.post(MISTRAL_API_URL, headers=headers, json=payload)
            response_data = response.json()
            answer = response_data["choices"][0]["message"]["content"]
            return Response({"reply": answer}, status=status.HTTP_200_OK)
        except Exception as e:
            return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
