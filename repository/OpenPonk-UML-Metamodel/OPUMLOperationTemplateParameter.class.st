"
An OperationTemplateParameter exposes an Operation as a formal parameter for a template.
"
Class {
	#name : 'OPUMLOperationTemplateParameter',
	#superclass : 'OPUMLElement',
	#instVars : [
		'parameteredElement'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> default [
	^ (sharedGeneralizations at: #TemplateParameter) default
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> default: aParameterableElement [
	(sharedGeneralizations at: #TemplateParameter) default: aParameterableElement
]

{ #category : 'initialization' }
OPUMLOperationTemplateParameter >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #TemplateParameter.
	}
]

{ #category : 'initialization' }
OPUMLOperationTemplateParameter >> initializeSharedGeneralizations [
	sharedGeneralizations at: #TemplateParameter put: (OPUMLTemplateParameter newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #OperationTemplateParameter put: self.
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> ownedDefault [
	^ (sharedGeneralizations at: #TemplateParameter) ownedDefault
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> ownedDefault: aParameterableElement [
	(sharedGeneralizations at: #TemplateParameter) ownedDefault: aParameterableElement
]

{ #category : 'accessing' }
OPUMLOperationTemplateParameter >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedDefault ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedParameteredElement ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> ownedParameteredElement [
	^ (sharedGeneralizations at: #TemplateParameter) ownedParameteredElement
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> ownedParameteredElement: aParameterableElement [
	(sharedGeneralizations at: #TemplateParameter) ownedParameteredElement: aParameterableElement
]

{ #category : 'accessing' }
OPUMLOperationTemplateParameter >> parameteredElement [
	"The Operation exposed by this OperationTemplateParameter."
	^ parameteredElement
]

{ #category : 'accessing' }
OPUMLOperationTemplateParameter >> parameteredElement: anOperation [
	"The Operation exposed by this OperationTemplateParameter."
	| anOldParameteredElement |
	anOldParameteredElement := parameteredElement.
	parameteredElement := anOperation.
	(OPUMLToOneLink on: self identity slot: #parameteredElement:)
		oppositeToOne: #templateParameter:;
		updateFrom: anOldParameteredElement to: parameteredElement
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> signature [
	^ (sharedGeneralizations at: #TemplateParameter) signature
]

{ #category : 'accessing - TemplateParameter' }
OPUMLOperationTemplateParameter >> signature: aTemplateSignature [
	(sharedGeneralizations at: #TemplateParameter) signature: aTemplateSignature
]

{ #category : 'subsetting' }
OPUMLOperationTemplateParameter >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #default: ifTrue: [ ^ #( #ownedDefault: ) ].
	aSlotSelector == #parameteredElement: ifTrue: [ ^ #( #ownedParameteredElement: ) ].
	^ #(  )
]
