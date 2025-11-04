from PIL import Image
import numpy as np
import dlib
from scipy.spatial import distance
import cv2
import mediapipe as mp
import time

# Initialiser le modèle
predictor = dlib.shape_predictor(r"C:\Users\ekoub\AndroidStudioProjects\pcdP\shape_predictor_68_face_landmarks.dat")
detector = dlib.get_frontal_face_detector()

(lStart, lEnd) = (42, 48)  # left eye landmark range
(rStart, rEnd) = (36, 42)  # right eye landmark range
(mStart, mEnd) = (60, 68)  # mouth landmark range

thresh_eye = 0.25
thresh_mouth = 0.5
frame_check = 20

mp_hands = mp.solutions.hands
hands = mp_hands.Hands(min_detection_confidence=0.5, min_tracking_confidence=0.5)

def eye_aspect_ratio(eye):
    A = distance.euclidean(eye[1], eye[5])
    B = distance.euclidean(eye[2], eye[4])
    C = distance.euclidean(eye[0], eye[3])
    return (A + B) / (2.0 * C)

def mouth_aspect_ratio(mouth):
    if len(mouth) < 11:
        return 0  # Pas assez de points, retourne MAR = 0 pour éviter erreur
    A = distance.euclidean(mouth[2], mouth[10])
    B = distance.euclidean(mouth[4], mouth[8])
    C = distance.euclidean(mouth[0], mouth[6])
    return (A + B) / (2.0 * C)


def detect_fatigue(image_path):
    img = cv2.imread(image_path)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

    subjects = detector(gray, 0)

    result = "NORMAL"

    # Détection des mains
    rgb_frame = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
    results = hands.process(rgb_frame)

    if results.multi_hand_landmarks:
        result = "TELEPHONE DETECTED"
        return result

    for subject in subjects:
        shape = predictor(gray, subject)
        shape = np.array([[p.x, p.y] for p in shape.parts()])

        leftEye = shape[lStart:lEnd]
        rightEye = shape[rStart:rEnd]
        ear = (eye_aspect_ratio(leftEye) + eye_aspect_ratio(rightEye)) / 2.0

        mouth = shape[mStart:mEnd]
        mar = mouth_aspect_ratio(mouth)

        if ear < thresh_eye:
            result = "FATIGUE DETECTED"
        elif mar > thresh_mouth:
            result = "BAILLEMENT DETECTED"

    return result
